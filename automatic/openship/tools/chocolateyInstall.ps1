$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/oblien/openship/releases/download/v2.1.2/Openship-win32-x64.zip'
  checksum64     = '5f2559f45ec734b0424c65857115ee9b8dd2b5e43732f8613b46d2ad69da9b37'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
