$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Tracer-Cloud/opensre/releases/download/v0.1.2026.12.14/opensre_0.1.2026.12.14_windows-x64.zip'
  checksum64     = 'b30f4498228eb8beceaa255cadad52ee20d0cbcf68862e2d524f9f0c237c6824'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
