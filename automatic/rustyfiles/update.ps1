import-module Chocolatey-AU
Import-Module (Join-Path $PSScriptRoot '../../au_shared.psm1') -Global

$repo = 'gelenmedya/rustyfiles'

function global:au_SearchReplace { Get-AuSearchReplace }

function global:au_GetLatest {
  # Betas (v1.3.0-beta.1) are prereleases, so /releases/latest skips them.
  Get-GitHubLatest -Repo $repo -Asset 'rustyfiles-win-Setup.exe'
}

update -ChecksumFor 64
