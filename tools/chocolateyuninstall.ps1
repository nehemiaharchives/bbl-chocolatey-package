$ErrorActionPreference = 'Stop'

$bblHome = Join-Path $env:USERPROFILE '.bbl'

if (Test-Path $bblHome) {
  Remove-Item -Recurse -Force $bblHome
}
