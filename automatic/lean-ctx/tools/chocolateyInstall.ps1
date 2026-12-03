$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.11/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = '6cec70cc6e357732937f2b215f5e0d334ee49ddd9f75fd3c5adadf74a7c5545d'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
