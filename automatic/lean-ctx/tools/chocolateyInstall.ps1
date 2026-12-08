$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.15/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = '033f09be5c74d4a861d600c0a4b8277f4047f5a3ecefa0b72035d1ad8c16674b'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
