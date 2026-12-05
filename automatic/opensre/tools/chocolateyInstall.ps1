$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Tracer-Cloud/opensre/releases/download/v0.1.2026.12.5/opensre_0.1.2026.12.5_windows-x64.zip'
  checksum64     = 'd9e5d4425ecb455e93590ddd2945f0d9889bc247c80cca133dd2925dd09c2664'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
