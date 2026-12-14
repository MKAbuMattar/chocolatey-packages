import-module Chocolatey-AU
Import-Module (Join-Path $PSScriptRoot '../../au_shared.psm1') -Global

$repo = 'Abdenasser/neohtop'

function global:au_SearchReplace { Get-AuSearchReplace }

# 1.3.0 dropped the portable NeoHtop_<version>_x64.exe and ships only the Tauri NSIS setup.
function global:au_GetLatest {
  Get-GitHubLatest -Repo $repo -Asset 'NeoHtop_{version}_x64-setup.exe'
}

update -ChecksumFor 64
