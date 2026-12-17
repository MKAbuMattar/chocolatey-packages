$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/apple/pkl/releases/download/0.33.2/pkl-windows-amd64.exe'
  checksum64     = '42c85c346980a2646cedf14aea76c58a612432efdf371851eb9379ab06683779'
  checksumType64 = 'sha256'
  fileFullPath   = Join-Path $toolsPath 'pkl.exe'
}

Get-ChocolateyWebFile @packageArgs
