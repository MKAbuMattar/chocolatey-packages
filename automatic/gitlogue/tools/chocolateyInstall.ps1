$ErrorActionPreference = 'Stop'

# The zip holds only gitlogue.exe, which choco shims onto PATH.
$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/unhappychoice/gitlogue/releases/download/v0.12.2/gitlogue-v0.12.2-x86_64-pc-windows-msvc.zip'
  checksum64     = 'e74df9ece92fd29b71af9ea859e009950129ce19064bb977b735545dc9a411bf'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
