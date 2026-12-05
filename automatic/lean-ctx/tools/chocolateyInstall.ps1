$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.13/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = 'cb57359bf6d3fa7262a81a68bf934dca39826450f5831ac984459e94bfe8d5e7'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
