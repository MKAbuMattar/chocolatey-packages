$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Q00/ouroboros/releases/download/v0.65.13/ouroboros-tui-x86_64-pc-windows-msvc.exe'
  checksum64     = '675f6f6afd451ed9cbf83dd7d6533188a1189b6725cc923ba31cc8d4469bff6d'
  checksumType64 = 'sha256'
  fileFullPath   = Join-Path $toolsPath 'ouroboros.exe'
}

Get-ChocolateyWebFile @packageArgs
