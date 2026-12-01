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
# `typst info` writes its report to stderr, so capture both streams.
typst_base=""
if command -v typst >/dev/null 2>&1; then
  typst_base="$(typst info 2>&1 | awk '
    /^[[:space:]]*Package path[[:space:]]/ {
      sub(/^[[:space:]]*Package path[[:space:]]*/, "")
      print
      exit
    }
  ' || true)"
fi

base=""
custom_base=0
if [ "$#" -ge 1 ]; then
  base="$1"
  custom_base=1
elif [ -n "${TYPST_PACKAGE_PATH:-}" ]; then
  base="$TYPST_PACKAGE_PATH"
  custom_base=1
elif [ -n "$typst_base" ]; then
  base="$typst_base"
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
  if [ -n "$typst_base" ]; then
    typst_base="$(cygpath -u "$typst_base")"
  fi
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

echo "Linked successfully."

# A custom package root is only used by typst if TYPST_PACKAGE_PATH is exported
# at compile time. Say so instead of suggesting a test command that cannot work.
needs_env=0
if [ "$custom_base" -eq 1 ] && [ -n "$typst_base" ] && [ "$base" != "$typst_base" ]; then
  needs_env=1
  echo "Warning: typst looks in $typst_base" >&2
  echo "         Export TYPST_PACKAGE_PATH when compiling, or re-run without a path argument." >&2
fi

echo "Test with:"
if [ "$needs_env" -eq 1 ]; then
  echo "  cd '$source_dir' && TYPST_PACKAGE_PATH='$base' typst compile template/main.typ"
else
  echo "  cd '$source_dir' && typst compile template/main.typ"
fi
