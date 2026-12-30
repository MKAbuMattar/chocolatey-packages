$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/ThinkInAIXYZ/deepchat/releases/download/v1.2.1/DeepChat-1.2.1-windows-x64.exe'
  checksum64     = '5d86ae04b29f00ee9d988efe8299766fc6b84ee2511f15e3bfaca747a55ca1b4'
  checksumType64 = 'sha256'
  softwareName   = 'DeepChat*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
