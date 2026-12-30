$ErrorActionPreference = 'Stop'

# An Inno Setup installer. It defaults to a per-user install; /ALLUSERS puts it in
# Program Files for every user, and choco's auto-uninstaller handles Inno entries.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/Koimsurai/Arke/releases/download/v0.15.2/arke-0.15.2-setup.exe'
  checksum64     = 'af1708f226daebd5bdeb49d2461a3248c8469c949c87033ee49ff633c151c7d0'
  checksumType64 = 'sha256'
  softwareName   = 'Arke'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP- /ALLUSERS'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
