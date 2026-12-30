$ErrorActionPreference = 'Stop'

# A per-machine WiX MSI, so Chocolatey's auto-uninstaller finds it by product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/FortoGraphy/prism-download-manager/releases/download/v1.4.5/Prism_1.4.5_x64_en-US.msi'
  checksum64     = '5e40644fea2e956bf6035270d8548c60a714e9f96aa78173516cfb1714519d7c'
  checksumType64 = 'sha256'
  softwareName   = 'Prism*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
