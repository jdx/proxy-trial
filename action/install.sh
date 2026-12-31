#!/usr/bin/env bash
# Installs the proxy-trial of this action's own release. The checksum comes from
# release.json beside this script, so whoever pins the action pins the program.
set -euo pipefail

lock="$(dirname "$0")/release.json"
case "$RUNNER_OS-$RUNNER_ARCH" in
  Linux-X64) target=x86_64-unknown-linux-gnu ext=tar.gz ;;
  macOS-ARM64) target=aarch64-apple-darwin ext=tar.gz ;;
  Windows-X64) target=x86_64-pc-windows-msvc ext=zip ;;
  *) echo "::error::no proxy-trial for $RUNNER_OS on $RUNNER_ARCH" && exit 1 ;;
esac
[ -f "$lock" ] || { echo "::error::this commit of the action belongs to no release"; exit 1; }

file="proxy-trial-$target.$ext"
version=$(jq -r .version "$lock" | tr -d '\r')
expected=$(jq -er --arg file "$file" '.files[$file]' "$lock" | tr -d '\r')
dir="$RUNNER_TEMP/proxy-trial-action"
mkdir -p "$dir/bin"

if [ -n "$FILES" ]; then
  # Before a release is out: the same file, from this folder.
  cp "$FILES/$file" "$dir/$file"
else
  gh release download "v$version" --repo jdx/proxy-trial --pattern "$file" --dir "$dir" --clobber
fi

cd "$dir"
if command -v sha256sum >/dev/null; then
  actual=$(sha256sum < "$file")
else
  actual=$(shasum -a 256 < "$file")
fi
actual=${actual%% *}
[ "$actual" = "$expected" ] || { echo "::error::$file is $actual, expected $expected"; exit 1; }

# Windows runners have no unzip, and only Windows' own tar reads zip files.
if [ "$ext" = zip ]; then
  "$(cygpath "$SYSTEMROOT")/System32/tar.exe" -xf "$file" -C bin
else
  tar -xzf "$file" -C bin
fi
[ "$(bin/proxy-trial --version | awk '{print $NF}' | tr -d '\r')" = "$version" ]
if command -v cygpath >/dev/null; then cygpath -w "$PWD/bin"; else echo "$PWD/bin"; fi >> "$GITHUB_PATH"
echo "Installed proxy-trial $version ($expected)"
