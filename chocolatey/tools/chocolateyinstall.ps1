$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url            = 'https://raincleaner.eu/download/driver/RainDriver-Setup-2.2.1-x86.exe'
  checksum       = '09B2ED89B27DFBE341567B97F76458EAFC35E8F3020F67A26AEC1DE6CB5DD6EF'
  checksumType   = 'sha256'
  url64bit       = 'https://raincleaner.eu/download/driver/RainDriver-Setup-2.2.1.exe'
  checksum64     = '38F29F28164DA70438735267D345713AD63E773810A780C7D1578F7CF6542440'
  checksumType64 = 'sha256'
  softwareName   = 'Rain Driver*'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
