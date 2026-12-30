$ErrorActionPreference = 'Stop'

# The zip holds only spotify_player.exe, which choco shims onto PATH.
$toolsPath = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  url64          = 'https://github.com/aome510/spotify-player/releases/download/v0.26.0/spotify_player-x86_64-pc-windows-msvc.zip'
  checksum64     = '9af9dc219903f6cde9aeb4c4660cde7498dafb5515bcf7d5a79e60918cf7f839'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsPath
}

Install-ChocolateyZipPackage @packageArgs
