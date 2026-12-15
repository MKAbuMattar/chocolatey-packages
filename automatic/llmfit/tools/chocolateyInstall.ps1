$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/AlexsJones/llmfit/releases/download/v1.1.26/llmfit-v1.1.26-x86_64-pc-windows-msvc.zip'
  checksum64     = '5c6dfa8e7b8ab4e8bdd267f107b2f892eedfe02245eb5ef3e37503f1ae468173'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
