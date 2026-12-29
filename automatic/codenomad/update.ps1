import-module Chocolatey-AU
Import-Module (Join-Path $PSScriptRoot '../../au_shared.psm1') -Global

$repo = 'NeuralNomadsAI/CodeNomad'

function global:au_SearchReplace { Get-AuSearchReplace }

function global:au_GetLatest {
  # 2.0 dropped the Electron zip for a native per-user setup.
  Get-GitHubLatest -Repo $repo -Asset 'CodeNomad-windows-x64-{version}-setup.exe'
}

update -ChecksumFor 64
