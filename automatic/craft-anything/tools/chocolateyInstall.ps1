$ErrorActionPreference = 'Stop'

# A per-machine install, so Chocolatey's auto-uninstaller finds it by product name.
# The Craft MSIs became dual-mode and install per user unless told ALLUSERS=1, which
# fails with 1603 beside an earlier per-machine copy.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/storytold/craft-anything/releases/download/v0.7.0/craft-anything-0.7.0-windows-x64.msi'
  checksum64     = '784de4d52b859c7f7750c361ee7fe3290527e8b24092f38738c11361edd926fe'
  checksumType64 = 'sha256'
  softwareName   = 'Craft Anything*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs

# The MSI also installs craft-anything-cli.exe, the app's command line and MCP server
# (`craft-anything-cli mcp`), but leaves it off PATH. The install folder differs between
# Craft apps, so find it.
$roots = @($env:ProgramFiles, ${env:ProgramFiles(x86)}) -ne $null
$cli = Get-ChildItem $roots -Recurse -Depth 2 -Filter 'craft-anything-cli.exe' -ErrorAction Ignore |
  Select-Object -First 1
if (!$cli) { throw 'craft-anything-cli.exe was not found after the install.' }
Install-BinFile -Name 'craft-anything-cli' -Path $cli.FullName
