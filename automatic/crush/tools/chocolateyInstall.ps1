$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/charmbracelet/crush/releases/download/v1.1.0/crush_1.1.0_Windows_x86_64.zip'
  checksum64     = 'b8375c4bd3ef83fb637b255c5ca745b1a1cc6f90c58939cba140360230f78780'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
