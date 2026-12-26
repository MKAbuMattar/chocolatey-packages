$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'EXE'
  url64          = 'https://github.com/QwenAudio/qwen-audio-agent/releases/download/v2.3.0/qwen-audio-agent-2.3.0-win-x64.exe'
  checksum64     = 'a1f60e12760cdb1e30b8a6e9a35fc24242d631a655da0d37aeeabfb71adf39d6'
  checksumType64 = 'sha256'
  softwareName   = 'Qwen Audio Agent*'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
