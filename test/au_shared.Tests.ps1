BeforeAll {
  Import-Module (Join-Path $PSScriptRoot '..' 'au_shared.psm1') -Force

  # The download has to exist, which is what failed: the URL was built for a release
  # that carried no such file.
  function Get-StatusCode {
    param([string]$Url)
    (Invoke-WebRequest $Url -Method Head -UseBasicParsing -MaximumRedirection 5).StatusCode
  }
}

# These call the real GitHub API. atom/atom is archived, so its releases never change:
# v1.60.0 is its latest, and AtomSetup-x64.msi was last attached to v1.18.0, 169
# releases down the list.
Describe 'Get-GitHubLatest against GitHub' -Tag 'Integration' {
  It 'picks the latest release when it carries the asset' {
    $latest = Get-GitHubLatest -Repo 'atom/atom' -Asset 'AtomSetup-x64.exe'
    $latest.Version | Should -Be '1.60.0'
    $latest.URL64 | Should -Be 'https://github.com/atom/atom/releases/download/v1.60.0/AtomSetup-x64.exe'
    Get-StatusCode $latest.URL64 | Should -Be 200
  }

  It 'falls back to the newest release carrying a named asset the latest lacks' {
    $latest = Get-GitHubLatest -Repo 'atom/atom' -Asset 'AtomSetup-x64.msi' -MaxPages 2 3>$null
    $latest.Version | Should -Be '1.18.0'
    $latest.URL64 | Should -Be 'https://github.com/atom/atom/releases/download/v1.18.0/AtomSetup-x64.msi'
    Get-StatusCode $latest.URL64 | Should -Be 200
  }

  It 'falls back the same way for an -AssetPattern' {
    $latest = Get-GitHubLatest -Repo 'atom/atom' -AssetPattern 'AtomSetup-x64.ms*' -MaxPages 2 3>$null
    $latest.Version | Should -Be '1.18.0'
    Get-StatusCode $latest.URL64 | Should -Be 200
  }

  # kortix-ai/CompanyOS v0.15.0 carried only Kortix-Setup-0.14.19.exe, so a wildcard check
  # passed and the URL built for 0.15.0 was a 404. Whichever release this resolves to,
  # the file named for its own version has to download.
  It 'returns a downloadable URL for a templated -Asset on kortix' {
    $latest = Get-GitHubLatest -Repo 'kortix-ai/CompanyOS' -Asset 'Kortix-Setup-{version}.exe' 3>$null
    $latest.URL64 | Should -Be "https://github.com/kortix-ai/CompanyOS/releases/download/v$($latest.Version)/Kortix-Setup-$($latest.Version).exe"
    Get-StatusCode $latest.URL64 | Should -Be 200
  }

  # The case that failed: meshery published v1.0.72 with no assets, and the asset
  # name built from its tag was a 404. Whichever release this resolves to, its URL has
  # to download.
  It 'returns a downloadable URL for a templated -Asset on meshery' {
    $latest = Get-GitHubLatest -Repo 'meshery/meshery' -Asset 'mesheryctl_{version}_Windows_x86_64.zip' 3>$null
    $latest.URL64 | Should -Be "https://github.com/meshery/meshery/releases/download/v$($latest.Version)/mesheryctl_$($latest.Version)_Windows_x86_64.zip"
    Get-StatusCode $latest.URL64 | Should -Be 200
  }
}

Describe 'Get-GitHubRelease when /releases/latest is missing' {
  It 'falls back to the newest stable release in the list' {
    Mock -ModuleName au_shared Invoke-GitHubApi -ParameterFilter { $Url -match '/releases/latest$' } {
      throw "GitHub API 404 for ${Url}: Not Found"
    }
    Mock -ModuleName au_shared Invoke-GitHubApi -ParameterFilter { $Url -match '/releases\?per_page=' } {
      @([pscustomobject]@{ tag_name = 'v2.0.0-rc1'; prerelease = $true; assets = @() },
        [pscustomobject]@{ tag_name = 'v1.9.0'; prerelease = $false; assets = @() })
    }
    (Get-GitHubRelease -Repo 'o/r').tag_name | Should -Be 'v1.9.0'
  }

  It 'still fails on other errors' {
    Mock -ModuleName au_shared Invoke-GitHubApi { throw "GitHub API 500 for ${Url}: boom" }
    { Get-GitHubRelease -Repo 'o/r' } | Should -Throw '*500*'
  }
}

Describe 'Get-GitHubLatest -RequireAsset with a templated -Asset' {
  It 'picks the newest release carrying the file named for its own version' {
    Mock -ModuleName au_shared Invoke-GitHubApi -ParameterFilter { $Url -match '/releases\?per_page=' } {
      @([pscustomobject]@{ tag_name = 'v0.18.13'; prerelease = $false; assets = @([pscustomobject]@{ name = 'App-0.18.8.exe' }) },
        [pscustomobject]@{ tag_name = 'v0.18.8'; prerelease = $false; assets = @([pscustomobject]@{ name = 'App-0.18.8.exe' }) })
    }
    $latest = Get-GitHubLatest -Repo 'o/r' -Asset 'App-{version}.exe' -RequireAsset -WarningVariable w
    $latest.Version | Should -Be '0.18.8'
    $latest.URL64 | Should -Be 'https://github.com/o/r/releases/download/v0.18.8/App-0.18.8.exe'
    $w | Should -BeNullOrEmpty
  }
}
