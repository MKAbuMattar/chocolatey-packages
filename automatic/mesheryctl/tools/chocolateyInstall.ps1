$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/meshery/meshery/releases/download/v1.0.84/mesheryctl_1.0.84_Windows_x86_64.zip'
  checksum64     = 'e4f7b83a742f569a90efde2fb6573dda13fe3ebf6ffd2beac26ef722cd542d6d'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
