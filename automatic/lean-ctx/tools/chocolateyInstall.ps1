$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.24/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = '91dd57c458488e2c5b3c7bfd521037a8196586041d669a52a3d1e0431d1b646e'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
