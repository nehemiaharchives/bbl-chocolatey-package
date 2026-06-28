$ErrorActionPreference = 'Stop'

$packageName = 'bbl'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$bblExe = Join-Path $toolsDir 'bbl.exe'

Get-ChocolateyWebFile `
  -PackageName $packageName `
  -FileFullPath $bblExe `
  -Url64bit 'https://github.com/nehemiaharchives/bbl/releases/download/v2.0/bbl-windows-x64.exe' `
  -Checksum64 '920a7e98bad24e5d19986474bb01df0a52812fc2287328f39b6f0ca1f4b14a8d' `
  -ChecksumType64 'sha256'

$bblHome = Join-Path $env:USERPROFILE '.bbl'
$packsDir = Join-Path $bblHome 'packs'
$binDir = Join-Path $bblHome 'bin'

New-Item -ItemType Directory -Force -Path $packsDir | Out-Null
New-Item -ItemType Directory -Force -Path $binDir | Out-Null

$assets = @(
  @{
    Url = 'https://github.com/nehemiaharchives/bbl/releases/download/v2.0/webus.zip'
    Path = Join-Path $packsDir 'webus.zip'
    Checksum = '58011beb5c12a079cf5256632ea17aa5b3da459f42b941660a46998d40eaab4d'
  },
  @{
    Url = 'https://github.com/nehemiaharchives/bbl/releases/download/v2.0/bbl-search-common-windows-x64.exe'
    Path = Join-Path $binDir 'bbl-search-common.exe'
    Checksum = '64c0898ec36863eda2eb7c365d099165a906ddb31605dae45222b1e52ad27676'
  }
)

foreach ($asset in $assets) {
  Get-ChocolateyWebFile `
    -PackageName $packageName `
    -FileFullPath $asset.Path `
    -Url64bit $asset.Url `
    -Checksum64 $asset.Checksum `
    -ChecksumType64 'sha256'
}
