$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.25/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = '5e3bd5de35aa03a68f055615b20fdd1b03214d96221010f22ae8f9e9c239d3bd'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
