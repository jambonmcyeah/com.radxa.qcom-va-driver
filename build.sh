#!/bin/sh
# Builds the extension for all supported runtimes into a Flatpak repository:
#   build.sh <url the folder "site" is served from> [GPG key to sign with]
set -eu
cd "$(dirname "$0")"
url=${1%/} key=${2-}
id=org.freedesktop.Platform.GL.qcom-va
runtimes="25.08"

rm -rf site
mkdir site
flatpak --user remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
for runtime in $runtimes; do
	manifest=$id.$runtime.tmp.yml
	sed "s/25\.08/$runtime/" $id.yml > "$manifest"
	flatpak-builder --user --install-deps-from=flathub --force-clean --disable-rofiles-fuse \
		${key:+--gpg-sign="$key"} --repo=site/repo build "$manifest"
	rm "$manifest"
done
flatpak build-update-repo --title="Qualcomm VA-API driver" --generate-static-deltas \
	${key:+--gpg-sign="$key"} site/repo

cat > site/qcom-va-driver.flatpakrepo <<EOF
[Flatpak Repo]
Title=Qualcomm VA-API driver
Url=$url/repo/
Homepage=https://github.com/jambonmcyeah/com.radxa.qcom-va-driver
Comment=Hardware video decoding and encoding on Qualcomm devices
EOF
[ -z "$key" ] || echo "GPGKey=$(gpg --export "$key" | base64 -w0)" >> site/qcom-va-driver.flatpakrepo
