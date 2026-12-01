# Link this repository into Typst's local package directory so that
#   #import "@preview/unofficial-fasthesis:0.1.0": thesis
# resolves during local testing. Safe to re-run; replaces an existing link.
#
# Usage (Windows PowerShell 5.1 or PowerShell 7 on Windows/Linux/macOS):
#   powershell.exe -NoProfile -ExecutionPolicy Bypass -File auto\link.ps1
#   pwsh -NoProfile -File ./auto/link.ps1 /custom/package/path
#   $env:TYPST_PACKAGE_PATH = "/custom/path"; ./auto/link.ps1
#
# On Windows a directory junction is created (no admin rights; native typst.exe
# can follow it). On Linux/macOS a symbolic link is created.

$ErrorActionPreference = 'Stop'

$name      = 'unofficial-fasthesis'
$version   = '0.1.0'
$namespace = 'preview'
$spec      = "$namespace/$name/$version"

$source = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path

$isWindows = ($env:OS -eq 'Windows_NT') -or `
  ([System.Environment]::OSVersion.Platform -eq [System.PlatformID]::Win32NT)

# --- Find the Typst package root ---------------------------------------------
# `typst info` prints its report to stderr. Merging stderr into the pipeline in
# PowerShell 5.1 creates ErrorRecords, which abort a script that uses
# $ErrorActionPreference = 'Stop'. Going through cmd.exe avoids that.
$typstBase = $null
if (Get-Command typst -ErrorAction SilentlyContinue) {
  if ($isWindows) {
    $info = (& cmd.exe /c "typst info 2>&1" | Out-String)
  }
  else {
    $info = (& typst info 2>&1 | Out-String)
  }
  $match = [regex]::Match($info, '(?m)^\s*Package path\s+(.+?)\s*$')
  if ($match.Success) { $typstBase = $match.Groups[1].Value }
}

$base = $null
$customBase = $false
if ($args.Count -ge 1) {
  $base = [string]$args[0]
  $customBase = $true
}
elseif ($env:TYPST_PACKAGE_PATH) {
  $base = $env:TYPST_PACKAGE_PATH
  $customBase = $true
}
elseif ($typstBase) {
  $base = $typstBase
}

if (-not $base) {
  if ($isWindows) {
    $appData = if ($env:APPDATA) { $env:APPDATA } else { Join-Path $env:USERPROFILE 'AppData\Roaming' }
    $base = Join-Path $appData 'typst\packages'
  }
  else {
    $isMac = [System.Runtime.InteropServices.RuntimeInformation]::IsOSPlatform(
      [System.Runtime.InteropServices.OSPlatform]::OSX)
    if ($isMac) {
      $base = Join-Path $HOME 'Library/Application Support/typst/packages'
    }
    else {
      $xdg = if ($env:XDG_DATA_HOME) { $env:XDG_DATA_HOME } else { Join-Path $HOME '.local/share' }
      $base = Join-Path $xdg 'typst/packages'
    }
  }
}

$target = [System.IO.Path]::GetFullPath((Join-Path $base $spec))

Write-Host "Package: @$spec"
Write-Host "From:    $source"
Write-Host "To:      $target"

$parent = Split-Path -Parent $target
if (-not (Test-Path -LiteralPath $parent)) {
  New-Item -ItemType Directory -Path $parent -Force | Out-Null
}

# Remove a previous link without following it into the source tree.
if (Test-Path -LiteralPath $target) {
  if ($isWindows) {
    # cmd's rmdir removes the junction itself, never its target contents.
    & cmd.exe /c "rmdir `"$target`"" 2>$null | Out-Null
  }
  else {
    Remove-Item -LiteralPath $target -Force -Recurse
  }
}
if (Test-Path -LiteralPath $target) {
  throw "Could not remove existing target: $target. Remove it manually and re-run."
}

if ($isWindows) {
  New-Item -ItemType Junction -Path $target -Target $source | Out-Null
}
else {
  New-Item -ItemType SymbolicLink -Path $target -Target $source | Out-Null
}

Write-Host "Linked successfully."

# A custom package root is only used by typst if TYPST_PACKAGE_PATH is set at
# compile time. Say so instead of suggesting a test command that cannot work.
$needsEnv = $false
if ($customBase -and $typstBase -and
    ([System.IO.Path]::GetFullPath($base) -ne [System.IO.Path]::GetFullPath($typstBase))) {
  $needsEnv = $true
  Write-Host "Warning: typst looks in $typstBase" -ForegroundColor Yellow
  Write-Host "         Set TYPST_PACKAGE_PATH when compiling, or re-run this script without a path argument." -ForegroundColor Yellow
}

Write-Host "Test with:"
if ($needsEnv) {
  Write-Host "  cd '$source'; `$env:TYPST_PACKAGE_PATH = '$base'; typst compile template/main.typ"
}
else {
  Write-Host "  cd '$source'; typst compile template/main.typ"
}
