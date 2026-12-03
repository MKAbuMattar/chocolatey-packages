$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/n0-computer/iroh/releases/download/v1.6.0/iroh-relay-v1.6.0-x86_64-pc-windows-msvc.zip'
  checksum64     = 'd7daf9a18ac12222cf64e020c5defaa2657f534bf3f41cb6e2e4d153065b0c61'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
