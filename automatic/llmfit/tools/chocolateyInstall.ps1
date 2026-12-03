$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/AlexsJones/llmfit/releases/download/v1.1.22/llmfit-v1.1.22-x86_64-pc-windows-msvc.zip'
  checksum64     = 'cb798f48a361beaed9e59b916cb43266407782e11816e6adc64c0e5adfb1b8c4'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
