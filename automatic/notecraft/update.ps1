import-module Chocolatey-AU
Import-Module (Join-Path $PSScriptRoot '../../au_shared.psm1') -Global

$repo = 'AlienTechSoftware/notecraft'

function global:au_SearchReplace { Get-AuSearchReplace }

function global:au_GetLatest {
  # The release also carries a portable zip and other platforms; this matches only
  # the x64 MSI.
  Get-GitHubLatest -Repo $repo -AssetPattern 'notecraft-*-windows-x64.msi'
}

update -ChecksumFor 64
