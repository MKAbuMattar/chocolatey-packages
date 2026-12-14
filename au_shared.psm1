<#
    .Synopsis
        Helpers shared by every automatic/<package>/update.ps1.

    .Description
        Almost every package in this repository is the same updater: read the newest
        GitHub release, turn its tag into a Chocolatey version, point url64 at one of
        its assets and the release notes at the release page. Keeping that copied into
        99 update.ps1 files meant a fix had to be applied 99 times, and in practice it
        never was.

        Each update.ps1 now imports this module and states only what is specific to
        its package: the repository, the asset it ships and, where upstream is awkward,
        the tag filter that finds the right release.

        The module is imported with -Global on purpose. AU calls au_GetLatest from
        inside its own module, so the helpers have to live in the global scope to be
        resolvable from there.
#>

# Chocolatey versions never carry the leading 'v' that most upstreams tag with.
$script:TagVersionPrefix = '^v'

function Get-GitHubHeaders {
    <#
        .Synopsis
            Authorization header for api.github.com, when a token is available.

        .Description
            Unauthenticated GitHub API calls are rate limited per IP, which a run over
            99 packages hits. CI always has a token; a local run without one still
            works, it just has fewer requests to spend.
    #>
    if ($Env:github_api_key) { @{ Authorization = "token $Env:github_api_key" } } else { @{} }
}

function Invoke-GitHubApi {
    <#
        .Synopsis
            GET a GitHub API URL and return the parsed JSON, keeping the token across
            redirects.

        .Description
            GitHub answers a renamed repository with a 301 to /repositories/<id>.
            Windows PowerShell 5.1, which the workflows run, follows that redirect but
            drops the Authorization header, so the request goes out anonymous and
            spends the runner IP's 60-an-hour budget. codewhale failed this way with
            "API rate limit exceeded for 52.250.243.33" although the token was set.
            Following the redirect by hand keeps the header, and the warning names the
            new location so the package can be pointed at it.
    #>
    [CmdletBinding()]
    param([Parameter(Mandatory)][string]$Url)

    $headers = Get-GitHubHeaders
    for ($hop = 0; $hop -lt 5; $hop++) {
        $request = [Net.HttpWebRequest]::Create($Url)
        $request.AllowAutoRedirect = $false
        $request.UserAgent = 'chocolatey-packages'
        $request.Accept = 'application/vnd.github+json'
        # HttpWebRequest does not ask for compression unless told to. A page of 100
        # releases is megabytes of JSON uncompressed: atom's took 91s this way and
        # dropped the connection mid-body, against 13s compressed.
        $request.AutomaticDecompression = [Net.DecompressionMethods]::GZip -bor [Net.DecompressionMethods]::Deflate
        foreach ($key in $headers.Keys) { $request.Headers[$key] = $headers[$key] }
        try { $response = $request.GetResponse() }
        catch [Net.WebException] {
            $response = $_.Exception.Response
            if (!$response) { throw }
        }
        try {
            $status = [int]$response.StatusCode
            if ($status -in 301, 302, 307, 308) {
                $next = $response.Headers['Location']
                Write-Warning "GitHub redirected $Url to $next; the repository was probably renamed."
                $Url = $next
                continue
            }
            $reader = New-Object IO.StreamReader($response.GetResponseStream())
            try { $body = $reader.ReadToEnd() } finally { $reader.Dispose() }
        }
        finally { $response.Dispose() }
        if ($status -ge 400) { throw "GitHub API $status for ${Url}: $body" }
        # Windows PowerShell 5.1's ConvertFrom-Json emits a JSON array as one object, so a
        # caller piping straight into Where-Object saw a single item: sharpemu's updater
        # found no release under 5.1 and all of them under 7. ForEach-Object writes the
        # elements one by one in both, the way PowerShell 7 already does.
        return $body | ConvertFrom-Json | ForEach-Object { $_ }
    }
    throw "Too many redirects for $Url"
}

function Get-GitHubRelease {
    <#
        .Synopsis
            The release a package should track, as returned by the GitHub API.

        .Description
            With no filter this is /releases/latest, which never returns a
            pre-release. Any filter means the newest release is not necessarily the
            right one - monorepos tag several components, some upstreams publish
            build-tagged releases next to semver ones, others publish releases with no
            assets at all - so the release list is searched instead and pre-releases
            are skipped.

        .Parameter Repo
            owner/name on GitHub.

        .Parameter TagPrefix
            Only consider tags starting with this, for repositories that publish more
            than one component.

        .Parameter TagPattern
            Regular expression the tag has to match.

        .Parameter WithAsset
            Only consider releases that actually carry an asset with this name.

        .Parameter WithAssetPattern
            Same, for an asset whose name carries the version and so cannot be named
            literally. ever-gauzy tags a release for every merge and attaches a build
            to roughly one in ten, so the newest tag is usually empty.

        .Parameter WithAssetTemplate
            Same, for a name built from each release's own tag: '{version}' and
            '{tag}' are filled in per release, as Get-GitHubLatest -Asset does.

        .Parameter PerPage
            How many releases to read per request. 100 is the GitHub maximum.

        .Parameter MaxPages
            How many pages to read before giving up. Raise it for a monorepo that
            releases fast enough to push the wanted component past the first page.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$Repo,
        [string]$TagPrefix,
        [string]$TagPattern,
        [string]$WithAsset,
        [string]$WithAssetPattern,
        [string]$WithAssetTemplate,
        [int]$PerPage = 100,
        [int]$MaxPages = 1
    )


    if (!$TagPrefix -and !$TagPattern -and !$WithAsset -and !$WithAssetPattern -and !$WithAssetTemplate) {
        # /releases/latest answers 404 while a repo has no release marked latest, as
        # VoiceStudio did on 7-8 Dec; the release list below still finds the newest.
        try { return Invoke-GitHubApi "https://api.github.com/repos/$Repo/releases/latest" }
        catch { if ("$_" -notmatch 'GitHub API 404') { throw } }
    }

    # A busy monorepo can push one component's newest release past the first page.
    # PostHog did exactly that, and posthog-cli started failing with "not in the last
    # 100 releases" while the release it wanted sat on page two.
    $release = $null
    for ($page = 1; $page -le $MaxPages -and !$release; $page++) {
        $releases = Invoke-GitHubApi "https://api.github.com/repos/$Repo/releases?per_page=$PerPage&page=$page"
        if (!$releases) { break }
        $release = $releases | Where-Object {
            -not $_.prerelease -and
            (!$TagPrefix -or $_.tag_name -like "$TagPrefix*") -and
            (!$TagPattern -or $_.tag_name -match $TagPattern) -and
            (!$WithAsset -or ($_.assets.name -contains $WithAsset)) -and
            (!$WithAssetPattern -or ($_.assets.name -like $WithAssetPattern)) -and
            (!$WithAssetTemplate -or ($_.assets.name -contains (Expand-AssetTemplate $WithAssetTemplate $_.tag_name $TagPrefix)))
        } | Select-Object -First 1
    }

    if (!$release) {
        $wanted = @(
            if ($TagPrefix) { "tag starting with '$TagPrefix'" }
            if ($TagPattern) { "tag matching '$TagPattern'" }
            if ($WithAsset) { "asset '$WithAsset'" }
            if ($WithAssetPattern) { "asset matching '$WithAssetPattern'" }
            if ($WithAssetTemplate) { "asset '$WithAssetTemplate' for its own version" }
        ) -join ', '
        throw "No stable release of $Repo with $wanted in the last $($PerPage * $MaxPages) releases"
    }

    $release
}

function Get-VersionFromTag {
    <#
        .Synopsis
            The Chocolatey version a release tag stands for.

        .Parameter Tag
            The upstream tag, such as 'v1.2.3' or 'desktop-v1.2.3'.

        .Parameter Prefix
            Component prefix to drop first, for repositories that tag more than one
            component. A leading 'v' is dropped either way.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$Tag,
        [string]$Prefix
    )

    $version = $Tag
    if ($Prefix) { $version = $version -replace ('^' + [regex]::Escape($Prefix)), '' }
    $version -replace $script:TagVersionPrefix, ''
}

function Expand-AssetTemplate {
    # The asset name a release should carry: '{version}' and '{tag}' filled from its tag.
    param([string]$Template, [string]$Tag, [string]$Prefix)
    $Template.Replace('{version}', (Get-VersionFromTag -Tag $Tag -Prefix $Prefix)).Replace('{tag}', $Tag)
}

function Get-GitHubAssetUrl {
    <#
        .Synopsis
            Download URL of a named asset of a release.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$Repo,
        [Parameter(Mandatory)][string]$Tag,
        [Parameter(Mandatory)][string]$Asset
    )

    "https://github.com/$Repo/releases/download/$Tag/$Asset"
}

function Get-GitHubReleaseNotesUrl {
    <#
        .Synopsis
            Release page of a tag, which is what the nuspec links as release notes.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$Repo,
        [Parameter(Mandatory)][string]$Tag
    )

    "https://github.com/$Repo/releases/tag/$Tag"
}

function Get-GitHubMatchingAsset {
    <#
        .Synopsis
            The first asset of a release whose name matches a wildcard.

        .Description
            For upstreams whose file names do not track the tag, so the URL cannot be
            built by hand and has to come from the release itself.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]$Release,
        [Parameter(Mandatory)][string]$Pattern
    )

    $asset = $Release.assets | Where-Object { $_.name -like $Pattern } | Select-Object -First 1
    if (!$asset) { throw "No asset matching $Pattern in release $($Release.tag_name)" }
    $asset
}

function Get-GitHubLatest {
    <#
        .Synopsis
            The $Latest hashtable for a package that tracks a GitHub release.

        .Description
            Covers the shape almost every package in this repository has: version from
            the tag, url64 built from or found in the release assets, release notes
            pointing at the release page. Packages upstream is awkward about build the
            hashtable themselves from the smaller helpers here.

        .Parameter Repo
            owner/name on GitHub.

        .Parameter Asset
            Name of the asset to download. '{version}' and '{tag}' are replaced with
            the values resolved from the release.

        .Parameter AssetPattern
            Wildcard matched against the names the release actually carries, for
            upstreams whose file names do not track the tag. Use instead of -Asset.

        .Parameter RequireAsset
            Search only releases that carry -Asset, for upstreams that publish
            releases without the Windows build. Without it, the release picked is
            still swapped for the newest one carrying the asset when it lacks it.

        .Parameter TagPrefix
            See Get-GitHubRelease. Also dropped from the tag to get the version.

        .Parameter TagPattern
            See Get-GitHubRelease.

        .Parameter NoReleaseNotes
            Leave ReleaseNotes out, for packages whose nuspec does not link the
            release page.

        .Parameter PerPage
            How many releases to look through, passed to Get-GitHubRelease. Raise it
            for repositories that publish more releases than the default before the
            one being tracked falls off the first page.

        .Example
            Get-GitHubLatest -Repo 'charmbracelet/crush' -Asset 'crush_{version}_Windows_x86_64.zip'

        .Example
            Get-GitHubLatest -Repo 'flet-dev/flet' -AssetPattern 'flet-windows.zip'
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$Repo,
        [string]$Asset,
        [string]$AssetPattern,
        [switch]$RequireAsset,
        [string]$TagPrefix,
        [string]$TagPattern,
        [switch]$NoReleaseNotes,
        [int]$PerPage = 100,
        [int]$MaxPages = 1
    )

    if (!$Asset -and !$AssetPattern) { throw 'Get-GitHubLatest needs -Asset or -AssetPattern' }
    # Releases are filtered by asset name, which is only known once the release is
    # picked, so a templated name cannot be the thing releases are searched for.
    if ($RequireAsset -and !$AssetPattern -and $Asset -match '{(version|tag)}') {
        throw 'Get-GitHubLatest -RequireAsset needs a literal -Asset or an -AssetPattern'
    }

    $find = @{ Repo = $Repo; PerPage = $PerPage; MaxPages = $MaxPages }
    if ($TagPrefix) { $find.TagPrefix = $TagPrefix }
    if ($TagPattern) { $find.TagPattern = $TagPattern }
    if ($RequireAsset) {
        if ($AssetPattern) { $find.WithAssetPattern = $AssetPattern }
        else { $find.WithAsset = $Asset }
    }

    $release = Get-GitHubRelease @find

    # Upstreams publish releases before their build uploads anything, or with no
    # Windows build at all: meshery's v1.0.72 came out empty, and mesheryctl failed on
    # a 404 for a file that never existed. When the release picked lacks the asset,
    # take the newest one that has it. A release that has it is picked as before.
    # A built name is checked exactly, not as a wildcard: kortix's v0.15.0 carried only
    # Kortix-Setup-0.14.19.exe, which matched Kortix-Setup-*.exe, so the URL built for
    # Kortix-Setup-0.15.0.exe was a 404.
    $has = if ($AssetPattern) { $release.assets.name -like $AssetPattern }
           else { $release.assets.name -contains (Expand-AssetTemplate $Asset $release.tag_name $TagPrefix) }
    if (!$RequireAsset -and !$has) {
        Write-Warning "$Repo $($release.tag_name) does not carry its '$(if ($AssetPattern) { $AssetPattern } else { $Asset })'; using the newest release that does"
        if ($AssetPattern) { $find.WithAssetPattern = $AssetPattern } else { $find.WithAssetTemplate = $Asset }
        $release = Get-GitHubRelease @find
    }

    $tag = $release.tag_name
    $version = Get-VersionFromTag -Tag $tag -Prefix $TagPrefix

    $url = if ($AssetPattern) {
        (Get-GitHubMatchingAsset -Release $release -Pattern $AssetPattern).browser_download_url
    }
    else {
        Get-GitHubAssetUrl -Repo $Repo -Tag $tag -Asset (Expand-AssetTemplate $Asset $tag $TagPrefix)
    }

    $latest = @{
        Version = $version
        URL64   = $url
    }
    if (!$NoReleaseNotes) { $latest.ReleaseNotes = Get-GitHubReleaseNotesUrl -Repo $Repo -Tag $tag }
    $latest
}

function Get-AuSearchReplace {
    <#
        .Synopsis
            The au_SearchReplace map every package in this repository uses.

        .Description
            AU rewrites the install script and the nuspec by regex. url64 and
            checksum64 live in tools\chocolateyInstall.ps1 and the release notes link
            in the nuspec, the same way in every package here.

        .Parameter NoReleaseNotes
            Leave the nuspec alone, for packages whose <releaseNotes> does not point
            at a per-release page and so never changes.
    #>
    [CmdletBinding()]
    param([switch]$NoReleaseNotes)

    # AU keeps the resolved values in $global:Latest. Qualified on purpose: an
    # unqualified $Latest is a local of AU's caller, which a module cannot see.
    $map = @{
        'tools\chocolateyInstall.ps1' = @{
            "(^\s*url64\s*=\s*)('.*')"      = "`$1'$($global:Latest.URL64)'"
            "(^\s*checksum64\s*=\s*)('.*')" = "`$1'$($global:Latest.Checksum64)'"
        }
    }
    if (!$NoReleaseNotes) {
        $map["$($global:Latest.PackageName).nuspec"] = @{
            "(<releaseNotes>).*(</releaseNotes>)" = "`${1}$($global:Latest.ReleaseNotes)`$2"
        }
    }
    $map
}

Export-ModuleMember -Function Get-GitHubHeaders, Invoke-GitHubApi, Get-GitHubRelease, Get-VersionFromTag,
    Get-GitHubAssetUrl, Get-GitHubReleaseNotesUrl, Get-GitHubMatchingAsset,
    Get-GitHubLatest, Get-AuSearchReplace
