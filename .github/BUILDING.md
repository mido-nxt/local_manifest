# Building Mido with GitHub Actions

Run **Build Mido LineageOS 24** from the Actions tab. Leave the workflow
branch on `4.19` and choose the source manifest in the dropdown.

| Manifest | Sources |
| --- | --- |
| `4.19-v2` (default) | 4.19 UCLAMP with libperfmgr |
| `4.19` | Stable 4.19 with SchedTune |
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

Download the artifact from the run summary and extract the outer archive
to get the LineageOS ZIP. The workflow uses the source tree's default
signing configuration. It does not inject release keys. Check signing
compatibility before installing over an existing build.
