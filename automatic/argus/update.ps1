import-module Chocolatey-AU
Import-Module (Join-Path $PSScriptRoot '../../au_shared.psm1') -Global

$repo = 'Ray-lea/Argus'

function global:au_SearchReplace { Get-AuSearchReplace }

function global:au_GetLatest {
  # The release also carries a portable exe and arm64 builds; this is the x64 setup.
  Get-GitHubLatest -Repo $repo -Asset 'Argus_{version}_x64-setup.exe'
}

update -ChecksumFor 64
