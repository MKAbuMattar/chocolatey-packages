$ErrorActionPreference = 'Stop'

$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/PostHog/posthog/releases/download/posthog-cli/v0.20.2/posthog-cli-x86_64-pc-windows-msvc.zip'
  checksum64     = '8d3b6be6ac57a9e5d50367392bc1caeec078af0aa9df3d4a7ed77d1d1af04109'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
