$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

# Upstream ships one self-contained executable. It is saved as rusty-teams.exe so
# Chocolatey shims `rusty-teams`; the nuspec excludes it from the package.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/danieldaeschle/rusty-teams/releases/download/v0.12.0/rusty-teams-0.12.0-windows-amd64.exe'
  checksum64     = 'e20d1cc6bac6d3ba6e0efcb5be85e4acba5305fa756ac5c1843f835628cb34a5'
  checksumType64 = 'sha256'
  fileFullPath   = Join-Path $toolsPath 'rusty-teams.exe'
}

Get-ChocolateyWebFile @packageArgs

# A GUI app, so the shim must not wait for it to exit.
New-Item (Join-Path $toolsPath 'rusty-teams.exe.gui') -ItemType File -Force | Out-Null
