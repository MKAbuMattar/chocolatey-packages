$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/n0-computer/iroh/releases/download/v1.7.0/iroh-dns-server-v1.7.0-x86_64-pc-windows-msvc.zip'
  checksum64     = '4b82afb744c5a1de893f23d763c0267af853957c70f9b2940dbc26d038040d9a'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
