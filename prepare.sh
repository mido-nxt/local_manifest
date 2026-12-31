#!/bin/bash
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail

kernel="$PWD/kernel/xiaomi/mido"
if [[ ! -f vendor/aospa/target/product/aospa-target.mk || ! -f "$kernel/aospa.bp" ]]; then
    echo "Run from the synced Calcite source root." >&2
    exit 1
fi

# Old local manifests installed additional Soong providers.
for bp in hardware/qcom-caf/common/Android.bp hardware/xiaomi/packages/RemoteButtons/Android.bp \
          hardware/lineage/interfaces/health/Android.bp hardware/qcom-caf/wlan/Android.bp \
          vendor/qcom/opensource/display/Android.bp; do
    if [[ -f "$bp" ]]; then
        echo "Stale Mido checkout at $bp. Review repo status and sync the updated manifest." >&2
        exit 1
    fi
done

# Soong resolves the legacy HAL header libraries before the inline kernel build.
obj="${OUT_DIR:-out}/mido-uapi"
mkdir -p "$obj"
obj=$(realpath "$obj")
make -s -C "$kernel" O="$obj" ARCH=arm64 -j4 \
    INSTALL_HDR_PATH="$kernel/aospa-headers" headers_install
test -s "$kernel/aospa-headers/include/media/msm_cam_sensor-legacy.h"
test -s "$kernel/aospa-headers/include/linux/msm_ion.h"
test -d "$kernel/aospa-headers/techpack/audio/include/sound"
