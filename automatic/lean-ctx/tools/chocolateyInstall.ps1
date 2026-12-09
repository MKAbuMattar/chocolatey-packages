$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.16/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = 'e0acc24e7931829ba35875144a46d3e9719615c18f88d3088b84ccc59c6b5d2b'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
