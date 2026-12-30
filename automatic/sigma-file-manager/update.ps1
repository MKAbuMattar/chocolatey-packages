import-module Chocolatey-AU
Import-Module (Join-Path $PSScriptRoot '../../au_shared.psm1') -Global

$repo = 'aleksey-hoffman/sigma-file-manager'

function global:au_SearchReplace { Get-AuSearchReplace }

function global:au_GetLatest {
  Get-GitHubLatest -Repo $repo -Asset 'Sigma-File-Manager-{version}-windows-setup.exe'
}

update -ChecksumFor 64
