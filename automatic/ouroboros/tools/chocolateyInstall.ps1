$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Q00/ouroboros/releases/download/v0.65.8/ouroboros-tui-x86_64-pc-windows-msvc.exe'
  checksum64     = 'f3d2bad5bb636f9fdfc9c6f5e9b029ec2fef00821c43072068612dd814a09bae'
  checksumType64 = 'sha256'
  fileFullPath   = Join-Path $toolsPath 'ouroboros.exe'
}

Get-ChocolateyWebFile @packageArgs
