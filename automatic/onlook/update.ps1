import-module Chocolatey-AU
Import-Module (Join-Path $PSScriptRoot '../../au_shared.psm1') -Global

$repo = 'onlook-dev/onlook'

function global:au_SearchReplace { Get-AuSearchReplace }

# Onlook 2.x is web only; the desktop setup was last shipped in 0.2.32.
function global:au_GetLatest {
  Get-GitHubLatest -Repo $repo -Asset 'Onlook-setup.exe' -RequireAsset
}

update -ChecksumFor 64
