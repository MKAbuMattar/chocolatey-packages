import-module Chocolatey-AU
Import-Module (Join-Path $PSScriptRoot '../../au_shared.psm1') -Global

$repo = 'opengeos/GeoLibre'

function global:au_SearchReplace { Get-AuSearchReplace }

function global:au_GetLatest {
  Get-GitHubLatest -Repo $repo -Asset 'GeoLibre.Desktop_{version}_x64_en-US.msi'
}

update -ChecksumFor 64
