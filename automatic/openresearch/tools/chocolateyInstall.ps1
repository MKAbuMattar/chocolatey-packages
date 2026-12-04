$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/alphaXiv/OpenResearch/releases/download/v0.2.32/openresearch-cli-x86_64-pc-windows-msvc.zip'
  checksum64     = '69df3f14071ee43c82eb737c98d676d996d8c478297b47c6ee4e76da3db1d871'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
