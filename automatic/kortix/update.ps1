import-module Chocolatey-AU
Import-Module (Join-Path $PSScriptRoot '../../au_shared.psm1') -Global

$repo = 'kortix-ai/CompanyOS'

function global:au_SearchReplace { Get-AuSearchReplace }

# Most tags carry a desktop build named for an older version (v0.18.13 has
# Kortix-Setup-0.18.8.exe), so search for the newest release whose own version matches.
function global:au_GetLatest {
  Get-GitHubLatest -Repo $repo -Asset 'Kortix-Setup-{version}.exe' -RequireAsset
}

update -ChecksumFor 64
