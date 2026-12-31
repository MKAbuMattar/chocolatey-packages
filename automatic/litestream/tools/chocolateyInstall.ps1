$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/benbjohnson/litestream/releases/download/v0.5.22/litestream-0.5.22-windows-x86_64.zip'
  checksum64     = 'ee5628ff131571d79a9c334a8d176ac46853fcdeed4ec65c92c316c725803077'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
