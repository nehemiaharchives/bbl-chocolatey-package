# bbl Chocolatey Package

Chocolatey package source for [bbl](https://github.com/nehemiaharchives/bbl), a command-line tool to read and search the Holy Bible in the terminal.

## Install

After the package is approved on the Chocolatey Community Repository:

```powershell
choco install bbl
```

To uninstall:

```powershell
choco uninstall bbl
```

## Package Behavior

Install downloads the Windows x64 release assets from `nehemiaharchives/bbl`:

- `bbl.exe` into the Chocolatey package tools directory, allowing Chocolatey to create the `bbl` shim.
- `webus.zip` into `%USERPROFILE%\.bbl\packs`.
- `bbl-search-common.exe` into `%USERPROFILE%\.bbl\bin`.

Uninstall removes `%USERPROFILE%\.bbl`.

This mirrors the install and uninstall behavior in the Scoop manifest at `../scoop-bucket/bucket/bbl.json`.

## Maintainer Workflow

Pack locally:

```powershell
choco pack bbl.nuspec --outputdirectory .
```

Test from this repository:

```powershell
choco install bbl --source . --yes --force --no-progress
choco uninstall bbl --yes --no-progress
```

Publish to Chocolatey:

```powershell
choco apikey --key <API_KEY> --source https://push.chocolatey.org/
choco push bbl.2.0.0.nupkg --source https://push.chocolatey.org/
```

The pushed package goes through Chocolatey automated checks and may require human moderation before `choco install bbl` works from the default community source.

## Files

- `bbl.nuspec` - Chocolatey package metadata.
- `tools/chocolateyinstall.ps1` - downloads verified release assets and prepares `%USERPROFILE%\.bbl`.
- `tools/chocolateyuninstall.ps1` - removes `%USERPROFILE%\.bbl`.

Generated `.nupkg` and log files are intentionally ignored.
