import-module Chocolatey-AU
Import-Module (Join-Path $PSScriptRoot '../../au_shared.psm1') -Global

$repo = 'vicanso/zedis'

function global:au_SearchReplace { Get-AuSearchReplace }

function global:au_GetLatest {
  # The release also carries a -fast build, zips and arm64; this is the plain x64 MSI.
  Get-GitHubLatest -Repo $repo -Asset 'zedis-windows-x86_64.msi'
}

update -ChecksumFor 64
