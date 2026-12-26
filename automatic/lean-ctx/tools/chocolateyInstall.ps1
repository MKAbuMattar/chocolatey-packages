$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.29/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = '975eee7164a7e759f1847a1146f638b2becaa4d6880ae051fc0f43ea852af9aa'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
