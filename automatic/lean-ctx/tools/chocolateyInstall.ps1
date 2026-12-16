$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/yvgude/lean-ctx/releases/download/v3.12.21/lean-ctx-x86_64-pc-windows-msvc.zip'
  checksum64     = 'e18e931192cbf5b28ea845a69ca63b50a89f0e44bbf3fcf9725185c8fa92eb50'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
