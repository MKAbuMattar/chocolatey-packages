$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.9/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = '772386ec6ce7de8899759c8106cb03ec43da8ee7885f137d6ddd9c7b87f1153b'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
