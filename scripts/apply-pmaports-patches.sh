#!/bin/sh
set -eu

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
pmaports_tree=${1:?usage: apply-pmaports-patches.sh /path/to/pmaports}

for patch in "$repo_root"/pmaports-patches/*.patch; do
	if git -C "$pmaports_tree" apply --reverse --check "$patch" 2>/dev/null; then
		echo "pmaports patch already applied: ${patch##*/}"
		continue
	fi
	git -C "$pmaports_tree" apply "$patch" || {
		echo "pmaports patch does not apply cleanly: $patch" >&2
		exit 1
	}
done

# Keep the standalone CI-tested backend and the rootfs package on one source.
sensor_pkg="$pmaports_tree/device/testing/iio-sensor-proxy-tetris"
mkdir -p "$sensor_pkg"
cp "$repo_root"/integrations/sensor-proxy/APKBUILD \
	"$repo_root"/integrations/sensor-proxy/*.c \
	"$repo_root"/integrations/sensor-proxy/*.h \
	"$repo_root"/integrations/sensor-proxy/*.patch \
	"$repo_root"/integrations/sensor-proxy/*.conf \
	"$repo_root"/integrations/sensor-proxy/*.service \
	"$repo_root"/integrations/sensor-proxy/*.rules "$sensor_pkg/"
