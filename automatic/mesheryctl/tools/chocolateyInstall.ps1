$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/meshery/meshery/releases/download/v1.0.86/mesheryctl_1.0.86_Windows_x86_64.zip'
  checksum64     = 'f561ee361d51cf72c06675d956b18b659b1de8ea1cfd53da0bfa7d24e76ee0f3'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
