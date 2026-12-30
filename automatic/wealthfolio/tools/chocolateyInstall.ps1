$ErrorActionPreference = 'Stop'

# A per-machine WiX MSI, so Chocolatey's auto-uninstaller finds it by product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/wealthfolio/wealthfolio/releases/download/v3.14.1/Wealthfolio_3.14.1_x64_en-US.msi'
  checksum64     = 'a0407c716f29045f765bf62a89cd0b5cd42c8cd8ab1bf8b58ade43dcbcdbeadb'
  checksumType64 = 'sha256'
  softwareName   = 'Wealthfolio*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
