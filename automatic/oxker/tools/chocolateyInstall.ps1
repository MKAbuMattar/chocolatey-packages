$ErrorActionPreference = 'Stop'

# The zip holds only oxker.exe, which choco shims onto PATH.
$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/mrjackwills/oxker/releases/download/v0.14.0/oxker_windows_x86_64.zip'
  checksum64     = '8ba6e6bb13800a7628599bd1ba94849ef9015a37f36191f1ccfad04468f49bdf'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
