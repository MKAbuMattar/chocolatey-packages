$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/benbjohnson/litestream/releases/download/v0.5.21/litestream-0.5.21-windows-x86_64.zip'
  checksum64     = '4803cf1edda6fc1a1178a0108094ba729c4a689ed466864faf40bb0e9edd6c28'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
