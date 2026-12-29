$ErrorActionPreference = 'Stop'

# CodeNomad's own Rust setup: it installs per user under %LocalAppData%\Programs\CodeNomad
# and registers a QuietUninstallString, so choco's auto uninstaller removes it. Up to
# 1.3.0 upstream shipped an Electron zip, which this package unpacked and shimmed.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/NeuralNomadsAI/CodeNomad/releases/download/v2.1.2/CodeNomad-windows-x64-2.1.2-setup.exe'
  checksum64     = '548e69fc59679fb540bb633ec3e36a794ac9f094c52e27bd12eb98f4960f1f67'
  checksumType64 = 'sha256'
  softwareName   = 'CodeNomad*'
  silentArgs     = '--silent'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
