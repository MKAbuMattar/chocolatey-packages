$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.14/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = '257bcfc092a5ed22e82d4156d44939ca7fd772edea32cf70fae8d3f414027390'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
