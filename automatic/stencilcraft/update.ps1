import-module Chocolatey-AU
Import-Module (Join-Path $PSScriptRoot '../../au_shared.psm1') -Global

$repo = 'storytold/stencilcraft'

function global:au_SearchReplace { Get-AuSearchReplace }

function global:au_GetLatest {
  # The release also carries an arm64 MSI and portable zips; this matches only the
  # x64 MSI. Daily nightlies are prereleases, so /releases/latest skips them.
  Get-GitHubLatest -Repo $repo -AssetPattern 'stencilcraft-*-windows-x64.msi'
}

update -ChecksumFor 64
