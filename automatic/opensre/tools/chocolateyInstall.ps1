$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Tracer-Cloud/opensre/releases/download/v0.1.2026.12.12/opensre_0.1.2026.12.12_windows-x64.zip'
  checksum64     = '03ce543b9a583a4dc7f9842f354456a0490cf2ecba2723d8e66a6ee6bad39353'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
