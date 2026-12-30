$ErrorActionPreference = 'Stop'

# An Inno Setup installer. It defaults to a per-user install; /ALLUSERS puts it in
# Program Files for every user, and choco's auto-uninstaller handles Inno entries.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/ShayanAbbas1/dbdelve/releases/download/v0.10.0/dbdelve-0.10.0-windows-x86_64-setup.exe'
  checksum64     = '96b9c733eea2381781e66d54d030a275132e8e044df89116783159461abfc232'
  checksumType64 = 'sha256'
  softwareName   = 'DBDelve'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP- /ALLUSERS'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
