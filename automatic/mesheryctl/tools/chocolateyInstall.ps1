$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/meshery/meshery/releases/download/v1.0.88/mesheryctl_1.0.88_Windows_x86_64.zip'
  checksum64     = '53d51753c168dc7577d7ad4a21c114f2ca0db07a52c3dd34b91fcf8aef1c74ab'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
