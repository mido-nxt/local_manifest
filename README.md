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
