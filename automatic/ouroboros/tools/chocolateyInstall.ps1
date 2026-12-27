$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Q00/ouroboros/releases/download/v0.65.11/ouroboros-tui-x86_64-pc-windows-msvc.exe'
  checksum64     = 'b837e873f8488e3e6426acda31547adf0d05ab24f9f1f4f1952a0585e4f7c11a'
  checksumType64 = 'sha256'
  fileFullPath   = Join-Path $toolsPath 'ouroboros.exe'
}

Get-ChocolateyWebFile @packageArgs
