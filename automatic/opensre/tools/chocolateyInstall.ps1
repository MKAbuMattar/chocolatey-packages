$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Tracer-Cloud/opensre/releases/download/v0.1.2026.12.21/opensre_0.1.2026.12.21_windows-x64.zip'
  checksum64     = '3961e60b0a4fb1ec6e4cb35e72d2a9b3619e53135f0271057cde07f409913c69'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
