$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/iwe-org/iwe/releases/download/iwe-v0.40.0/iwe-v0.40.0-x86_64-pc-windows-msvc.zip'
  checksum64     = '61ecea60215fad590b008635bbfb64dd52ef5fe141bb7cf1a2f6e584ebb16621'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
