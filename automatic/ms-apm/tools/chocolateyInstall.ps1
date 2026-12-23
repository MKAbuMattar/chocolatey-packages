$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/microsoft/apm/releases/download/v1.0.1/apm-windows-x86_64.zip'
  checksum64     = 'f2352409315cdd429dfe2d5edbd59406de9bb9a66d02c3c61d6d4d629d3bc080'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
