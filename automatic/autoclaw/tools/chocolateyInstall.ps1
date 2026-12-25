$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://autoglm-public-oss.z.ai/autoclaw/updates/autoclaw-1.21.0-setup.exe'
  checksum64     = '8b2d56d4e56245e561cfb93b9b93c2a833fe8fe0d2813dd4c11dface7d256158'
  checksumType64 = 'sha256'
  softwareName   = 'AutoClaw*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
