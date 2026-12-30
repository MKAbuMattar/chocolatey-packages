import-module Chocolatey-AU
Import-Module (Join-Path $PSScriptRoot '../../au_shared.psm1') -Global

$repo = 'unhappychoice/gitlogue'

function global:au_SearchReplace { Get-AuSearchReplace }

function global:au_GetLatest {
  Get-GitHubLatest -Repo $repo -Asset 'gitlogue-v{version}-x86_64-pc-windows-msvc.zip'
}

update -ChecksumFor 64
