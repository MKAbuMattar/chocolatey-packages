$ErrorActionPreference = 'Stop'

# A per-machine install, so Chocolatey's auto-uninstaller finds it by product name.
# The Craft MSIs became dual-mode and install per user unless told ALLUSERS=1, which
# fails with 1603 beside an earlier per-machine copy.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/storytold/materialcraft/releases/download/v0.5.0/materialcraft-0.5.0-windows-x64.msi'
  checksum64     = '7b4ff188cc343af94f34480408f6625b8a6b1de621ca495b776d1b26d92078b0'
  checksumType64 = 'sha256'
  softwareName   = 'MaterialCraft*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs

# The MSI also installs materialcraft-cli.exe, the app's command line and MCP server
# (`materialcraft-cli mcp`), but leaves it off PATH. The install folder differs between
# Craft apps, so find it.
$roots = @($env:ProgramFiles, ${env:ProgramFiles(x86)}) -ne $null
$cli = Get-ChildItem $roots -Recurse -Depth 2 -Filter 'materialcraft-cli.exe' -ErrorAction Ignore |
  Select-Object -First 1
if (!$cli) { throw 'materialcraft-cli.exe was not found after the install.' }
Install-BinFile -Name 'materialcraft-cli' -Path $cli.FullName
