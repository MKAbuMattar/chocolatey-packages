$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Tracer-Cloud/opensre/releases/download/v0.1.2026.12.19/opensre_0.1.2026.12.19_windows-x64.zip'
  checksum64     = 'bc0735f34d22737b8d8e9728b90430aaf017f6f8f2e402b33339beddb6fc1d2a'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
