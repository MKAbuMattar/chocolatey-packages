$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/oblien/openship/releases/download/v2.1.5/Openship-win32-x64.zip'
  checksum64     = '461d06d0f3ba8732a9fe44ee4694e3db265e8b3090049cdf5b669ace64596bbe'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
