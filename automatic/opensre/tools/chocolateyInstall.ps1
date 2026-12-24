$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Tracer-Cloud/opensre/releases/download/v0.1.2026.12.24/opensre_0.1.2026.12.24_windows-x64.zip'
  checksum64     = 'b3656c8ddca607fd46ee1c9a49e2cece40706d4d1576135cc6252f06542c5e52'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
