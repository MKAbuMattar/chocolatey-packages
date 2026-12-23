$ErrorActionPreference = 'Stop'

# Inno Setup. It installs per machine when run as administrator, as choco does.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/ymusic-io/YMusicV4/releases/download/release-v4.0.30/YMusic-4.0.30-windows-x64-setup.exe'
  checksum64     = '89ed492c4337c1afe11964904f13e1f79b6b200c5aab678a349cfa48fb3be5b8'
  checksumType64 = 'sha256'
  softwareName   = 'YMusic*'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
