$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Tracer-Cloud/opensre/releases/download/v0.1.2026.12.10/opensre_0.1.2026.12.10_windows-x64.zip'
  checksum64     = 'a053906f2a56fc4f47e484521f8318f2585e9d945c9e99078b8b8da8f14d7dc7'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
