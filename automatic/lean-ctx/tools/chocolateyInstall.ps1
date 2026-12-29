$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.31/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = 'fb8cba07ddf56ae1b97585c3c86716b68773d35881abda091b6f3a0c3b67dbb8'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
