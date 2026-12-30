import-module Chocolatey-AU
Import-Module (Join-Path $PSScriptRoot '../../au_shared.psm1') -Global

$repo = 'cinnyapp/cinny-desktop'

function global:au_SearchReplace { Get-AuSearchReplace }

function global:au_GetLatest {
  # The no_updater MSI, so Chocolatey stays in charge of upgrades.
  Get-GitHubLatest -Repo $repo -Asset 'Cinny_desktop-x86_64-no_updater.msi'
}

update -ChecksumFor 64
