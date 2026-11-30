$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/rtk-ai/rtk/releases/download/v1.3.0/rtk-x86_64-pc-windows-msvc.zip'
  checksum64     = '350863b6a2ad31f6a359b4ce63a644e3fe859be6fd070dd0ea971b2bd4c0b971'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
