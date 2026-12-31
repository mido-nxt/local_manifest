# Paranoid Android Calcite for Mido

Experimental Android 17 port for the Snapdragon Redmi Note 4. Use a fresh
source directory and an account with access to the Mido repositories.

```bash
repo init -u https://github.com/AOSPA/manifest -b calcite --depth=1
git clone -b aospa --single-branch https://github.com/mido-nxt/local_manifest .repo/local_manifests
repo sync -c --no-tags -j8
.repo/local_manifests/prepare.sh
./rom-build.sh mido
```

Rerun the preparation script after syncing kernel changes. It exports
sanitized 4.19 userspace headers for Soong. Calcite builds the kernel inline
using the MSM8953 defconfig and the Xiaomi fragment.

The product uses non-A/B retrofit partitions. Verify partition sizes, VINTF
and SELinux on the first build before testing on hardware.

## Updating an existing Calcite checkout

Run from the ROM root. Review local changes first, especially any manual
workarounds in Qualcomm display, USB, dataservices or Google interfaces.
Save those changes before syncing.

```bash
repo status
git -C .repo/local_manifests pull --ff-only origin aospa
repo sync -c --no-tags -j8
.repo/local_manifests/prepare.sh
./rom-build.sh mido
```

Use a full sync so repo restores the Calcite projects and retires the
previous local projects. If repo reports a dirty obsolete project, save
its changes and move that checkout outside the source tree before retrying.
Keep the existing build output for an incremental build.

Calcite owns the platform interfaces, display stack, data services, IPA,
USB and WLAN. The local manifest adds the Mido trees, msm8953 audio,
display and media HALs, Pixel power libraries, legacy SELinux policy
and non-A/B OTA support. It does not replace any Calcite projects.
