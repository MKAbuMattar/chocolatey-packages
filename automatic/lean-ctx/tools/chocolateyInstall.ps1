$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.26/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = 'f5d60d61eb923bdd6bced123be8cd82779d4b2489c8fba0d19468fe3d0457e4a'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
