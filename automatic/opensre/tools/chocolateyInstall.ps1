$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Tracer-Cloud/opensre/releases/download/v0.1.2026.12.20/opensre_0.1.2026.12.20_windows-x64.zip'
  checksum64     = 'abbd8c3fa09f9063c76fdef1cad06313f4f79fa2ca8aefff80815a2418c76894'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
