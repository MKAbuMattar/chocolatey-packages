$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

# Upstream ships one self-contained executable. It is saved as rusty-teams.exe so
# Chocolatey shims `rusty-teams`; the nuspec excludes it from the package.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/danieldaeschle/rusty-teams/releases/download/v0.13.0/rusty-teams-0.13.0-windows-amd64.exe'
  checksum64     = '306825457e10f9aba2ab7ac51f0f5704083a3dee86ef8371ec54479c36d63046'
  checksumType64 = 'sha256'
  fileFullPath   = Join-Path $toolsPath 'rusty-teams.exe'
}

Get-ChocolateyWebFile @packageArgs

# A GUI app, so the shim must not wait for it to exit.
New-Item (Join-Path $toolsPath 'rusty-teams.exe.gui') -ItemType File -Force | Out-Null
