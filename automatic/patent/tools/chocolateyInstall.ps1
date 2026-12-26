$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/r14dd/patent/releases/download/v0.16.0/patent-x86_64-pc-windows-msvc.zip'
  checksum64     = '370a901acf3d088469f16bca5f5dcffbdd6d3574a62c90abf87f76b73fe1d1c1'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
