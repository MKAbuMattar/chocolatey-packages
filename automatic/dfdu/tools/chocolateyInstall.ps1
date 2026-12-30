$ErrorActionPreference = 'Stop'

# The zip holds dfdu.exe, which choco shims onto PATH.
$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/jordond/dfdu/releases/download/v0.6.4/dfdu-x86_64-pc-windows-msvc.zip'
  checksum64     = 'c7ae7d2281ac37cc43a6896780160da90b6dd6cbccd3df7dcc21e91d7f623740'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
