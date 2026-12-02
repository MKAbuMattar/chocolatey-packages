$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/iwe-org/iwe/releases/download/iwe-v0.37.0/iwe-v0.37.0-x86_64-pc-windows-msvc.zip'
  checksum64     = 'e912264de6402f77fac537428d8a6b0700e9aaf8e45d659ff337887ff7967838'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
