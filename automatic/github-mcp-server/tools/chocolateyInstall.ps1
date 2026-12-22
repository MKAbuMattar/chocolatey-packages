$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/github/github-mcp-server/releases/download/v2.4.2/github-mcp-server_Windows_x86_64.zip'
  checksum64     = '56b1fdcaa3a1cb6b596a8ca22a37e5d597846553ad9b7f551eada6651ad63aa0'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
