$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/r14dd/patent/releases/download/v0.15.0/patent-x86_64-pc-windows-msvc.zip'
  checksum64     = '76e1cbb660c2e3078e05977b67df00f0d62faa5b3f3026e250bf249664087f87'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
