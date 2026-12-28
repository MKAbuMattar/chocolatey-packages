$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/AlexsJones/llmfit/releases/download/v1.1.28/llmfit-v1.1.28-x86_64-pc-windows-msvc.zip'
  checksum64     = '8508e657af49f7eb5ea22aeee1df5ea83fffabb3a9dfe9b9410ef7c72e837768'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
