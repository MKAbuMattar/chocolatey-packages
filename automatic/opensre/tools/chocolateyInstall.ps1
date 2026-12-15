$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Tracer-Cloud/opensre/releases/download/v0.1.2026.12.15/opensre_0.1.2026.12.15_windows-x64.zip'
  checksum64     = '8f4ed8aae2131fcf2e8a6f14c985247e4ec4d637ce29fdb2451eecadb215b10d'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
