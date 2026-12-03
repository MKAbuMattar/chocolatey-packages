$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Tracer-Cloud/opensre/releases/download/v0.1.2026.12.3/opensre_0.1.2026.12.3_windows-x64.zip'
  checksum64     = 'f8d0bc21ba8948fe1f8385c2798121da643b4647105d4bcc9e84d7f7d28462cc'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
