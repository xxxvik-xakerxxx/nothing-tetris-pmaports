#!/bin/sh
set -eu

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
pmaports_tree=${1:?usage: stage-sensor-proxy-package.sh /path/to/pmaports}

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
