$ErrorActionPreference = 'Stop'

# A Tauri NSIS installer, so /S. It installs per user, into the account running choco.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/aleksey-hoffman/sigma-file-manager/releases/download/v2.4.0/Sigma-File-Manager-2.4.0-windows-setup.exe'
  checksum64     = '5ddb18e21ce57314a2e1dde41572b0e175bc0a8a992474db177e31ff7d440c0d'
  checksumType64 = 'sha256'
  softwareName   = 'Sigma File Manager'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
