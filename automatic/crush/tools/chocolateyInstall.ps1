$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/charmbracelet/crush/releases/download/v1.2.0/crush_1.2.0_Windows_x86_64.zip'
  checksum64     = '89ab212e7f59f2ddd9d1ca29838f3b3f6b58e53a790ef1268de3899ebf66ead7'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
