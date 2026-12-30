$ErrorActionPreference = 'Stop'

# The zip holds elio.exe in a versioned folder; choco shims it onto PATH.
$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/elio-fm/elio/releases/download/v1.16.0/elio-1.16.0-x86_64-pc-windows-msvc.zip'
  checksum64     = '94a4d7fe6fb8c8f07a44a71d25240caf2b780dd908387d74c3705b43f3a67a71'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
