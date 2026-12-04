$ErrorActionPreference = 'Stop'

$toolsPath = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/prefix-dev/pixi/releases/download/v0.86.0/pixi-x86_64-pc-windows-msvc.exe'
  checksum64     = 'b19e238dd4c27c9c76498c2a612ba180f81bdc1a67db6ef94207e2e4f26ad8d2'
  checksumType64 = 'sha256'
  fileFullPath   = Join-Path $toolsPath 'pixi.exe'
}

Get-ChocolateyWebFile @packageArgs
