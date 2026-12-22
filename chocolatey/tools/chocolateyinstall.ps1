$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url            = 'https://raincleaner.eu/download/driver/RainDriver-Setup-2.2.0-x86.exe'
  checksum       = '5643F7F7985D9702B10E567266BD537E992ADB6169A1068E11EBA50E59DBE051'
  checksumType   = 'sha256'
  url64bit       = 'https://raincleaner.eu/download/driver/RainDriver-Setup-2.2.0.exe'
  checksum64     = '02BCE4D6DD46C2CF2DF997D4AB95E587E1C7D659B98DE022F8A44FF8897D903E'
  checksumType64 = 'sha256'
  softwareName   = 'Rain Driver*'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
