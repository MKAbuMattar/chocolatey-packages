$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/iwe-org/iwe/releases/download/iwe-v0.41.0/iwe-v0.41.0-x86_64-pc-windows-msvc.zip'
  checksum64     = '6edde123b1b4c296cd9cc638df843eeefb72d08c88d6b8af08ada627d1e3ae12'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
