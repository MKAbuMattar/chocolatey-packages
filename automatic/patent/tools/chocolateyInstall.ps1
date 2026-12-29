$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/r14dd/patent/releases/download/v0.17.0/patent-x86_64-pc-windows-msvc.zip'
  checksum64     = '2ef0e5562be85e3d7581996ad53bab695e7b348cd70d29ad03316be0f5b06ead'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
