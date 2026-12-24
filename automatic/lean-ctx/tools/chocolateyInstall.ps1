$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.28/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = 'efd7aba5072cdf3e80ae2947e27729a21a77c1296b8873ab8b8152cdbbb9aaf9'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
