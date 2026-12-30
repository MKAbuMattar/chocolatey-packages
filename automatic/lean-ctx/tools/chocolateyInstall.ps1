$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.32/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = '4acf507aa5b0086349f6ce3b0ff69726d5776bbe5a361c011fe6963fc253fd26'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
