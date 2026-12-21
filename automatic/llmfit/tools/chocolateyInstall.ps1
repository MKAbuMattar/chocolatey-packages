$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/AlexsJones/llmfit/releases/download/v1.1.27/llmfit-v1.1.27-x86_64-pc-windows-msvc.zip'
  checksum64     = '019204e80bf3e2da16208833bd0b93445ed3e83dd33113b65a53d88e9030a118'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
