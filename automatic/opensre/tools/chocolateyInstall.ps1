$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Tracer-Cloud/opensre/releases/download/v0.1.2026.12.6/opensre_0.1.2026.12.6_windows-x64.zip'
  checksum64     = '9fad9a74f20e2b8c4a1d8e81185d19f9af690bf65b4772ced1ae2e8a73ac69b2'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
