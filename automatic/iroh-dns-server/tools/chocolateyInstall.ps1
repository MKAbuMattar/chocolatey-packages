$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/n0-computer/iroh/releases/download/v1.6.0/iroh-dns-server-v1.6.0-x86_64-pc-windows-msvc.zip'
  checksum64     = '3acef8aaa390448ee8b12cd37243d6503d7e0fb55c0ba3096c437e3a1e96342a'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
