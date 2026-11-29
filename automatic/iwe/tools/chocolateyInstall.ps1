$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/iwe-org/iwe/releases/download/iwe-v0.36.1/iwe-v0.36.1-x86_64-pc-windows-msvc.zip'
  checksum64     = '93886657ad9bca53139c351114f992c696d9c2d3f4989599ceda59d0ee6012cb'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
