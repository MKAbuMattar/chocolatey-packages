$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Q00/ouroboros/releases/download/v0.65.9/ouroboros-tui-x86_64-pc-windows-msvc.exe'
  checksum64     = 'cd0b3e708e086044558548e6ef3c1d47c322f7b9ef6f27df02d98c87cadbfd66'
  checksumType64 = 'sha256'
  fileFullPath   = Join-Path $toolsPath 'ouroboros.exe'
}

Get-ChocolateyWebFile @packageArgs
