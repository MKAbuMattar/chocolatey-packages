$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Tracer-Cloud/opensre/releases/download/v0.1.2026.12.17/opensre_0.1.2026.12.17_windows-x64.zip'
  checksum64     = 'bcc905720e108a359fa80d47fcf50d691cce6cc11c60eb7894d3eb31a2debd87'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
