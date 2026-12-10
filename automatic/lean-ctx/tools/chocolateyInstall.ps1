$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.17/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = '16b3bab3d4c25c0406bbb2d1523c9e03bad515201a886b217e22c3a474681d2a'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
