#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

tag=${1:-$(gh release view --repo SusieeTheLinuxUser/Lil-Ptero --json tagName -q .tagName)}
rm -f repo/*.apk
gh release download "$tag" --repo SusieeTheLinuxUser/Lil-Ptero --pattern '*.apk' --dir repo
for abi in arm64-v8a armeabi-v7a x86_64; do
  mv "repo/app-$abi-release.apk" "repo/lilptero-$tag-$abi.apk"
done

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
gh api "repos/SusieeTheLinuxUser/Lil-Ptero/tarball/$tag" > "$tmp/source.tar.gz"
mkdir -p "$tmp/source"
tar -xzf "$tmp/source.tar.gz" -C "$tmp/source" --wildcards '*/fastlane/metadata/android/en-US/*'
src=$(find "$tmp/source" -type d -path '*/fastlane/metadata/android/en-US' -print -quit)
test -n "$src"
rm -rf metadata/dev.susiee.lilptero/en-US
mkdir -p metadata/dev.susiee.lilptero
cp -a "$src" metadata/dev.susiee.lilptero/en-US
mkdir -p repo/icons
cp metadata/dev.susiee.lilptero/en-US/images/icon.png repo/icons/icon.png
chmod 600 config.yml
FDROID=${FDROID:-fdroid}
$FDROID update
