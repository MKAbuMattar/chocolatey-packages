$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/AlexsJones/llmfit/releases/download/v1.1.24/llmfit-v1.1.24-x86_64-pc-windows-msvc.zip'
  checksum64     = '24371a56c7359b1ef7fdb701468a73c6ad9815e21177448497039100ec4ed8d8'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
