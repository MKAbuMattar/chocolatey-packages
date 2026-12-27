$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/iwe-org/iwe/releases/download/iwe-v0.41.1/iwe-v0.41.1-x86_64-pc-windows-msvc.zip'
  checksum64     = '65385d2d17e5135f48839743a9e35d7db97d03a3ce4830def49208b1db44acc1'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
