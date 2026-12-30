$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

# Upstream ships one self-contained executable. It is saved as ecopaste.exe so
# Chocolatey shims `ecopaste`; the nuspec excludes it from the package.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/ayangweb/EcoPaste/releases/download/v2.4.1/ecopaste-2.4.1-windows-x64.exe'
  checksum64     = '67a7590290a1584ea392f4bf923104988c73d011b59490455febf8765f32078c'
  checksumType64 = 'sha256'
  fileFullPath   = Join-Path $toolsPath 'ecopaste.exe'
}

Get-ChocolateyWebFile @packageArgs

# A GUI app, so the shim must not wait for it to exit.
New-Item (Join-Path $toolsPath 'ecopaste.exe.gui') -ItemType File -Force | Out-Null
