$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.23/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = 'b74717b2b50baef9cf8fd6a90ccc7a1c109c1b1661ab8b07e7a7798b4030d8d2'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
