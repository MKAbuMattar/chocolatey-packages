$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/meshery/meshery/releases/download/v1.0.87/mesheryctl_1.0.87_Windows_x86_64.zip'
  checksum64     = '60f2630cc215b659f8045cade0f644a2e3518b6147efd3aab05230bfb9d1c4ba'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
