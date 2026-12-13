$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/AlexsJones/llmfit/releases/download/v1.1.23/llmfit-v1.1.23-x86_64-pc-windows-msvc.zip'
  checksum64     = '7852212f634a1b2b636f9c37f5e25c3cdda6b07db7f13665d2fec9ab605c59b2'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
