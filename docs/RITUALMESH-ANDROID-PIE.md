# RitualMesh Android PIE migration (AQT80)

Status: **work in progress, not a verified APK or firmware build**.

## Scope

Preserve the original ZShaolin Android terminal UI, resource files, embedded Terminal IDE components, JNI terminal bridge, and upstream authorship. Do not overwrite the original resources or repackage an APK before testing.

Target recovery device: AQT80, ARMv7 Cortex-A7-class, Android 5.1.1 / API 22 target. Working TWRP recovery is present; the mounted ext4 `/system` partition contains only `lost+found`. Android firmware restoration is separate from this source-code migration.

## Verified source paths

- `termapk/AndroidManifest.xml`: original `targetSdkVersion=14` and `maxSdkVersion=20`; branch proposes `targetSdkVersion=22` with no maximum. Validate runtime behavior before merging.
- `termapk/jni/Application.mk`: `APP_ABI := armeabi-v7a`.
- `termapk/jni/Android.mk`: JNI shared library `libjackpal-androidterm2` built from `termExec.cpp` with `-ldl -llog`.
- `termapk/libs/armeabi/libjackpal-androidterm2.so`: prebuilt library, not yet validated for the API 22 target. Keep as reference until a newly built library passes testing.
- `build/conf.zsh` and `wrap/static-*`: legacy cross-toolchain setup requires separate review and migration.

## Two native targets, different ABIs

1. **Android/Bionic**: build standalone ARM executables using an Android NDK targeting API 21 or 22 with **`-fPIE`** during compilation and **`-pie`** when linking (verify resulting ELF is `ET_DYN` and uses Android's `/system/bin/linker`). Build JNI `.so` modules with **`-fPIC`** and `-shared` through `ndk-build`. Do not link Android JNI against musl.
2. **Linux/musl**: the existing Dyne `arm-linux-musleabihf-` toolchain has produced working standalone ARMv7 static PIE binaries using **`-fPIE -static-pie`**. Keep these binaries separate from Android/Bionic executables; hard-float ABI and Android's Bionic runtime are not interchangeable.

For Android 5.1.1, a historical NDK such as r16b may be useful, but verify host compatibility and compiler support before selecting it. A matching Android SDK platform, JDK and legacy Ant build path are also required; none have been confirmed installed on Clearinghouse.

## Acceptance criteria before merge

- Confirm the manifest builds; test changed target-SDK behaviors (storage, permissions, external tools, activity and keyboard lifecycle).
- Rebuild `libjackpal-androidterm2.so` for `armeabi-v7a`; verify its ELF dependencies and JNI loads.
- Audit binaries extracted or invoked by the APK; ensure Android/Bionic executables use PIE and Linux/musl binaries are deployed separately.
- Verify the Terminal IDE UI, input method, terminal spawning, file permissions and launch scripts on restored Android 5.1.1.
- Preserve and inventory `termapk/res/` (including keyboard XML layouts, icons and audio) and `termapk/src/`.
- Build and sign a development APK; install and test it on the AQT80 after compatible firmware is restored.
- Independently back up `/data/.dyne` before any firmware changes; do not erase modem NV, persist, recovery or userdata partitions.

## Immediate next steps on Clearinghouse

```sh
cd ~/AQT80/sources/ZShaolin
cat termapk/jni/Android.mk termapk/jni/Application.mk
file termapk/libs/armeabi/libjackpal-androidterm2.so
readelf -h -d termapk/libs/armeabi/libjackpal-androidterm2.so
git remote -v
git status --short --branch
```

No APK, Android firmware, or SIM compatibility is claimed operational by this branch.
