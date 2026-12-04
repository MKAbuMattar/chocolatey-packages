$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.12/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = '40110a8c6fdf0b6163a8b4d867f12f1e8c6af6fa75377a563f5d8a84c00e52c4'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
