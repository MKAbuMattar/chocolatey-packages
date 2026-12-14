import-module Chocolatey-AU
Import-Module (Join-Path $PSScriptRoot '../../au_shared.psm1') -Global

$repo = 'Guepard-Corp/gfs'

function global:au_SearchReplace { Get-AuSearchReplace }

# Releases after 0.5.3 ship only the Linux build, so search for the newest with Windows.
function global:au_GetLatest {
  Get-GitHubLatest -Repo $repo -Asset 'gfs-windows-x86_64.tar.gz' -RequireAsset
}

update -ChecksumFor 64
