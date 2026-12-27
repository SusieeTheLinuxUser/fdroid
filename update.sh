#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

lil=SusieeTheLinuxUser/Lil-Ptero
drip=SusieeTheLinuxUser/drip
lil_tag=${1:-$(gh release view --repo "$lil" --json tagName -q .tagName)}
drip_tag=${2:-$(gh release view --repo "$drip" --json tagName -q .tagName)}
for tag in "$lil_tag" "$drip_tag"; do
  [[ $tag =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || exit 1
done

# Build from scratch so a failed download cannot reuse yesterday's files.
root=$PWD
read -r -a fdroid_cmd <<< "${FDROID:-fdroid}"
if [[ ${fdroid_cmd[0]} == */* && ${fdroid_cmd[0]} != /* ]]; then
  fdroid_cmd[0]="$root/${fdroid_cmd[0]}"
fi
stage=$(mktemp -d "$root/.publish.XXXXXXXX")
cleanup() {
  trap '' HUP INT TERM
  if [[ -d "$stage/previous" && ! -e "$root/repo" ]]; then
    mv "$stage/previous" "$root/repo" || {
      echo "Restore failed. Previous repository saved in $stage/previous" >&2
      return 1
    }
  fi
  rm -rf "$stage"
}
trap cleanup EXIT
trap 'exit 129' HUP
trap 'exit 130' INT
trap 'exit 143' TERM
mkdir -p "$stage"/{metadata,repo}
cp metadata/*.yml "$stage/metadata/"
cp icon.png "$stage/"
install -m 600 config.yml "$stage/config.yml"
ln -s "$root/keystore.p12" "$stage/keystore.p12"
cd "$stage"

store_listing() {
  local project=$1 tag=$2 id=$3 locale
  shift 3
  gh api "repos/$project/tarball/$tag" > source.tar.gz
  mkdir -p "metadata/$id"
  for locale in "$@"; do
    tar -xzf source.tar.gz -C "metadata/$id" --strip-components=4 --wildcards "*/fastlane/metadata/android/$locale/*"
    test -s "metadata/$id/$locale/title.txt"
  done
  test -s "metadata/$id/en-US/images/icon.png"
}

gh release download "$lil_tag" --repo "$lil" --pattern '*.apk' --dir .
for abi in arm64-v8a armeabi-v7a x86_64; do
  mv "app-$abi-release.apk" "repo/lilptero-$lil_tag-$abi.apk"
done
store_listing "$lil" "$lil_tag" dev.susiee.lilptero en-US

gh release download "$drip_tag" --repo "$drip" --pattern "drip-$drip_tag.apk" --dir repo
store_listing "$drip" "$drip_tag" io.github.susieethelinuxuser.drip en-US pl-PL

"${fdroid_cmd[@]}" update
# fdroidserver can skip APKs with unexpected signatures without failing the run.
jq -e --arg lil "${lil_tag#v}" --arg drip "${drip_tag#v}" '
  def versions($id): [.packages[$id].versions[].manifest.versionName];
  versions("dev.susiee.lilptero") == [$lil, $lil, $lil] and
  versions("io.github.susieethelinuxuser.drip") == [$drip]
' repo/index-v2.json >/dev/null
test -s repo/entry.jar
cd "$root"
if [[ -e repo ]]; then mv repo "$stage/previous"; fi
mv "$stage/repo" repo
