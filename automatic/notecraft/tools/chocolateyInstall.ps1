$ErrorActionPreference = 'Stop'

# A per-machine install (ALLUSERS=1), so Chocolatey's auto-uninstaller finds it by
# product name.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/AlienTechSoftware/notecraft/releases/download/v0.0.47/notecraft-0.0.47-windows-x64.msi'
  checksum64     = 'b507f79b60a39af6a89fda6346ba0446dd2956706ef3afcb9ed7225768abfa8f'
  checksumType64 = 'sha256'
  softwareName   = 'NoteCraft*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs

# The MSI also installs notecraft-cli.exe, the app's command line, but leaves it off
# PATH, so find it and shim it.
$roots = @($env:ProgramFiles, ${env:ProgramFiles(x86)}) -ne $null
$cli = Get-ChildItem $roots -Recurse -Depth 2 -Filter 'notecraft-cli.exe' -ErrorAction Ignore |
  Select-Object -First 1
if (!$cli) { throw 'notecraft-cli.exe was not found after the install.' }
Install-BinFile -Name 'notecraft-cli' -Path $cli.FullName
