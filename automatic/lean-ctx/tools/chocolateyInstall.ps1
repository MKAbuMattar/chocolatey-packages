$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.27/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = '30b0b6a127a94b02bee60ce804eb60bdeb10a64eb6a76f5fd9e6f84397706b84'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
