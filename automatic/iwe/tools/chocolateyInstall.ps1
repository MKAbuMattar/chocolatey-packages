$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/iwe-org/iwe/releases/download/iwe-v0.39.1/iwe-v0.39.1-x86_64-pc-windows-msvc.zip'
  checksum64     = '84d0dd58022c70a79da00a180ce7fa3603565ca06c980af59772494443e34b5b'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
