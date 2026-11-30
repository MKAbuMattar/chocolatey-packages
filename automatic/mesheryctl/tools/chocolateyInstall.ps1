$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/meshery/meshery/releases/download/v1.0.85/mesheryctl_1.0.85_Windows_x86_64.zip'
  checksum64     = '194ed02e1b82a4f5faec2ec17c88a0ada6f2b3111ed569551c70f78b75fb7287'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
