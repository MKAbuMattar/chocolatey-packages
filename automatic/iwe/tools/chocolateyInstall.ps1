$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/iwe-org/iwe/releases/download/iwe-v0.39.0/iwe-v0.39.0-x86_64-pc-windows-msvc.zip'
  checksum64     = 'b97bc52d17aa70f0921b14b71e3056c493d4f118829edc0d16a43707ca508407'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
