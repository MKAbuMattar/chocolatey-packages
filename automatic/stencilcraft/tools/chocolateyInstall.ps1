$ErrorActionPreference = 'Stop'

# A per-machine install, so Chocolatey's auto-uninstaller finds it by product name.
# The Craft MSIs became dual-mode and install per user unless told ALLUSERS=1, which
# fails with 1603 beside an earlier per-machine copy.
$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64          = 'https://github.com/storytold/stencilcraft/releases/download/v0.1.1/stencilcraft-0.1.1-windows-x64.msi'
  checksum64     = 'db7a3c33f5cc7ce193636ae4630589abe46f3cd1c696a82aa087ad675e7e014a'
  checksumType64 = 'sha256'
  softwareName   = 'StencilCraft*'
  silentArgs     = '/qn /norestart ALLUSERS=1'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs

# The MSI also installs stencilcraft-cli.exe, the app's command line and MCP server
# (`stencilcraft-cli mcp`), but leaves it off PATH. The install folder differs between
# Craft apps, so find it.
$roots = @($env:ProgramFiles, ${env:ProgramFiles(x86)}) -ne $null
$cli = Get-ChildItem $roots -Recurse -Depth 2 -Filter 'stencilcraft-cli.exe' -ErrorAction Ignore |
  Select-Object -First 1
if (!$cli) { throw 'stencilcraft-cli.exe was not found after the install.' }
Install-BinFile -Name 'stencilcraft-cli' -Path $cli.FullName
