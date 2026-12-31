$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Q00/ouroboros/releases/download/v0.65.12/ouroboros-tui-x86_64-pc-windows-msvc.exe'
  checksum64     = 'ca3204a5d9cd4d79579fc0f96b5919b513aa02793cea157cecbd89b6ae24da69'
  checksumType64 = 'sha256'
  fileFullPath   = Join-Path $toolsPath 'ouroboros.exe'
}

Get-ChocolateyWebFile @packageArgs
