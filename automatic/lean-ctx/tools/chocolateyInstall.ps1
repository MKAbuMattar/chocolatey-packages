$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.20/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = 'dbc50d920c6bf786680de78d3ec34f2363fb1dc4aca8b25b1825bb723c25c781'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
