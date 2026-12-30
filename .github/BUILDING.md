# Building Mido with GitHub Actions

Run **Build Mido LineageOS 24** from the Actions tab. Select the
manifest branch under **Use workflow from**. The run uses its exact commit
for the XML, kernel header patch and SystemUI patch.

For a manual 4.19 build, apply the QS patch from the ROM source root
after syncing LineageOS 24 and before building.

```sh
git -C frameworks/base apply "$PWD"/.repo/local_manifests/frameworks/base/*.patch
```

| Manifest | Sources |
| --- | --- |
| `4.19-v2` | 4.19 UCLAMP with libperfmgr |
| `4.19` (default) | Stable 4.19 with SchedTune |
| `5.4` | 5.4 UCLAMP with the matching Qualcomm HALs |

## Runner

Provide a trusted x64 Ubuntu runner with 64 GB RAM and at least 400 GiB
free in the runner temp directory. Prefer 600 GB or more for a clean build.
Use a larger GitHub-hosted Ubuntu runner or an isolated self-hosted runner
with Android build dependencies, Git LFS and curl installed.

The workflow requests the label `mido-builder`. To use a different label,
set the repository Actions variable `MIDO_RUNNER`. A job will remain queued
if no matching runner is available. GitHub-hosted larger runners may incur
charges. Each run starts from a fresh checkout and has a six-hour timeout.

## Access and output

For private Mido projects, add the Actions secret `MIDO_READ_TOKEN` with
read-only Contents access to the required mido-nxt source repositories.
The workflow uses this credential during source sync only.

Successful builds appear on the repository Releases page as prereleases
with the branch name, ROM ZIP and SHA-256 checksum. The build job has
read-only repository access. Only the release job needs Contents write
access. Build artifacts expire after three days. Release assets remain
until removed.

For ZIPs of 2 GiB or larger, download all numbered parts and the checksum
into an empty directory. On Linux, reconstruct and verify the ZIP with

```sh
set -- lineage-*-mido.zip.sha256
checksum=$1
cat lineage-*-mido.zip.part-* > "${checksum%.sha256}"
sha256sum -c "$checksum"
```

Do not flash individual parts. The workflow uses the source tree's default
signing configuration. It does not inject release keys. Check signing
compatibility before installing over an existing build.

### Local builds

For Mido 4.19, apply the Power HAL patch once after syncing a fresh
LineageOS 24.0 tree. Run this from the Android source root.

```sh
git -C hardware/google/pixel am "$PWD"/.repo/local_manifests/hardware/google/pixel/*.patch
```

The patch lets Mido skip Pixel scheduler profiles while keeping ADPF active.
The build workflow applies it automatically.
