$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/charmbracelet/crush/releases/download/v1.0.0/crush_1.0.0_Windows_x86_64.zip'
  checksum64     = 'bc7bd061544c18d1241a1182f8f0a3bc034f7061a1dd21178c243f75dc438229'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
