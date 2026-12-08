$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/controlplaneio-fluxcd/flux-operator/releases/download/v0.64.1/flux-operator_0.64.1_windows_amd64.zip'
  checksum64     = '8a036aa239f4cbc75d7e9505f902e14b4ee2e198af1a7092a7c69811e5b2044f'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
