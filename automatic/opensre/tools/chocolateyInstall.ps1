$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/Tracer-Cloud/opensre/releases/download/v0.1.2026.12.4/opensre_0.1.2026.12.4_windows-x64.zip'
  checksum64     = 'e1e94ec1647cb488d0080c8afb029180180d57b1d449d4e7af167a367a4d4eaa'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
