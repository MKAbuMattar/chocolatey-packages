$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/oblien/openship/releases/download/v2.1.0/Openship-win32-x64.zip'
  checksum64     = 'eac498070b88b60458c2b0c5e9d8f9b7e3b6bd38ed8e324d2cd288e2ba9f415c'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
