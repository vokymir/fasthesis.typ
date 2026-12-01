#!/usr/bin/env bash
# Link this repository into Typst's local package directory so that
#   #import "@preview/unofficial-fasthesis:0.1.0": thesis
# resolves during local testing. Safe to re-run; replaces an existing link.
#
# Usage:
#   ./auto/link.sh                    # autodetect the package directory
#   ./auto/link.sh /custom/path      # override the package directory
#   TYPST_PACKAGE_PATH=/custom/path ./auto/link.sh
#
# Works on Windows (Git Bash / MSYS2 / Cygwin), Linux, and macOS.
# On Windows a directory junction is used: no admin rights required and native
# typst.exe can follow it (plain MSYS symlinks cannot).

set -euo pipefail

NAME="unofficial-fasthesis"
VERSION="0.1.0"
NAMESPACE="preview"
SPEC="$NAMESPACE/$NAME/$VERSION"

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source_dir="$(cd -- "$script_dir/.." && pwd)"

uname_s="$(uname -s 2>/dev/null || echo unknown)"
case "$uname_s" in
  MINGW*|MSYS*|CYGWIN*|Windows_NT) is_windows=1 ;;
  *) is_windows=0 ;;
esac

cmd_bin=""
if [ "$is_windows" -eq 1 ]; then
  for candidate in cmd.exe cmd; do
    if command -v "$candidate" >/dev/null 2>&1; then
      cmd_bin="$candidate"
      break
    fi
  done
fi

# --- Locate the Typst package root ------------------------------------------
base=""
if [ "$#" -ge 1 ]; then
  base="$1"
elif [ -n "${TYPST_PACKAGE_PATH:-}" ]; then
  base="$TYPST_PACKAGE_PATH"
elif command -v typst >/dev/null 2>&1; then
  base="$(typst info 2>/dev/null | awk '
    /^[[:space:]]*Package path[[:space:]]/ {
      sub(/^[[:space:]]*Package path[[:space:]]*/, "")
      print
      exit
    }
  ' || true)"
fi

if [ -z "$base" ]; then
  if [ "$is_windows" -eq 1 ]; then
    base="$(cygpath -u "${APPDATA:-${USERPROFILE:-$HOME}/AppData/Roaming}")/typst/packages"
  elif [ "$uname_s" = "Darwin" ]; then
    base="$HOME/Library/Application Support/typst/packages"
  else
    base="${XDG_DATA_HOME:-$HOME/.local/share}/typst/packages"
  fi
fi

# `typst info` reports native paths on Windows; convert them to a bash path.
if [ "$is_windows" -eq 1 ] && command -v cygpath >/dev/null 2>&1; then
  base="$(cygpath -u "$base")"
fi

target="$base/$SPEC"

echo "Package: @$SPEC"
echo "From:    $source_dir"
echo "To:      $target"

mkdir -p -- "$(dirname -- "$target")"

# Remove a previous link/copy without following it into the source tree.
if [ -n "$cmd_bin" ]; then
  win_target="$(cygpath -w "$target")"
  MSYS_NO_PATHCONV=1 "$cmd_bin" /c "rmdir \"$win_target\"" >/dev/null 2>&1 || true
elif [ -L "$target" ]; then
  rm -f -- "$target"
elif [ -e "$target" ]; then
  rm -rf -- "$target"
fi

if [ -e "$target" ] || [ -L "$target" ]; then
  echo "Could not remove existing target: $target" >&2
  echo "Remove it manually and re-run this script." >&2
  exit 1
fi

# Create the new link.
if [ -n "$cmd_bin" ]; then
  win_source="$(cygpath -w "$source_dir")"
  MSYS_NO_PATHCONV=1 "$cmd_bin" /c "mklink /J \"$win_target\" \"$win_source\""
else
  ln -s -- "$source_dir" "$target"
fi

echo "Linked successfully. Test with:"
echo "  cd '$source_dir' && typst compile template/main.typ"
