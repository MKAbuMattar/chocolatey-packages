$ErrorActionPreference = 'Stop'

# Velopack setup: installs per user under %LocalAppData%\rustyfiles and
# registers a QuietUninstallString, so choco's auto uninstaller removes it.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/gelenmedya/rustyfiles/releases/download/v1.3.3/rustyfiles-win-Setup.exe'
  checksum64     = '279d9c10f6d67260a65a08278aeaa7f40d5b1c6c4d64533f6c7a62192feb8a05'
  checksumType64 = 'sha256'
  softwareName   = 'rustyfiles*'
  silentArgs     = '--silent'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
