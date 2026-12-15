$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/microsoft/apm/releases/download/v0.40.3/apm-windows-x86_64.zip'
  checksum64     = '9609449b00fbc929a7ed0f4b618fe1c412aeda8f2f1b8ed9acdffce030a47a80'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
