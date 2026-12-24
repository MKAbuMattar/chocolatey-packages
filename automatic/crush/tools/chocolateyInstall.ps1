$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/charmbracelet/crush/releases/download/v1.2.1/crush_1.2.1_Windows_x86_64.zip'
  checksum64     = '9df6cf3880bb82dc3bdb63588090217e77c6780a4b49882436b42a9fbc1b2ae3'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
