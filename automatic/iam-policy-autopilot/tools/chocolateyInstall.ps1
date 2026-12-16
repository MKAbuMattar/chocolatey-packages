$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/awslabs/iam-policy-autopilot/releases/download/0.5.0/iam-policy-autopilot-0.5.0-x86_64-pc-windows-msvc.zip'
  checksum64     = '1cfac9e9bccdc9ad4bc589e4a04089e2b96b7fcb707e44548f0fb21e3c3c34f9'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
