$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.10/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = 'e7874a50ba4cb99d5dfabe45edfd6a3672b7170ed54d3eca4893e65283adb297'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
