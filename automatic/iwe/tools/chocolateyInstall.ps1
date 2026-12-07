$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/iwe-org/iwe/releases/download/iwe-v0.38.0/iwe-v0.38.0-x86_64-pc-windows-msvc.zip'
  checksum64     = 'c1f5d587c193cbc0a546d9a7e09b1972fbf85d836b0b96e8572b49029c2d0c9d'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
