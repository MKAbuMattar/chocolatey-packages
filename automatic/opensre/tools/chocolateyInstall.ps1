$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Tracer-Cloud/opensre/releases/download/v0.1.2027.1.2/opensre_0.1.2027.1.2_windows-x64.zip'
  checksum64     = '46de9eeecb3a84797675fca8432a49407cf4486915a457e9b22ddfe7b57c2e20'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
