$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Tracer-Cloud/opensre/releases/download/v0.1.2026.11.30/opensre_0.1.2026.11.30_windows-x64.zip'
  checksum64     = '4798bae673ac8e14db3c1a3e5a42faaee6e0343675953ba2d6ec3ed32b943332'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
