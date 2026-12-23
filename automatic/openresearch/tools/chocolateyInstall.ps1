$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/alphaXiv/OpenResearch/releases/download/v0.3.0/openresearch-cli-x86_64-pc-windows-msvc.zip'
  checksum64     = '7c35d5cc491c025ecf3249adb022f757b7ef0496cc1c6502992542321dde6dfc'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
