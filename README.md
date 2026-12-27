# Nothing Camera (CMF Phone 1 / Tetris) — Universal Root Module (`v1.0`)

Standalone **Magisk / KernelSU / APatch / FolkPatch** module packaging the patched `NTCamera` (`16.1.00.93.20`, Gate 7.20) port from `HyperOS4_CMF`.

## Compatibility
- **Device:** CMF Phone 1 (`Tetris` / `A015`, Dimensity 7300 / `mt6878`) **only**.
- **ROMs:** Works on any Android 14–17 custom ROM (AOSP, LineageOS, crDroid, PixelOS, HyperOS, etc.) **whose `/vendor` includes Nothing's camera HAL (`vendor.noth.hardware.camera-service`)** and MediaTek ISP HAL (`vendor.mediatek.hardware.camera.isphal`).
- **Root managers:** Magisk v24+, KernelSU / KernelSU Next, APatch, FolkPatch.

## What's Included
- `/system_ext/priv-app/NTCamera/NTCamera.apk` (`a62d449d...`):
  - Missing framework class shims (`classes8.dex`: `NtFeaturesUtils`, `EventObserver`, `IThermalStateListener`, `IThermalMitigationRegistry`, `Flags`)
  - Android 17 `finalizeOutputConfigurations` compatibility fix (`NtCameraCompat`)
  - Edge-to-edge Home gesture fix (`NavigationBarHelper.isGestureNavigationEnabled -> false`)
  - EXIF empty-ASCII save fix (`ExifOutputStream.writeTagValue` guard — fixes 100 s save timeout)
  - `SpecialTypeProvider` / `TrustedPartners` self-trust fix
  - `NcfBokehMode.configPhysicalCameraIdsByZoom` bounds guard
- `/system_ext/etc/permissions/privapp-permissions-NTCamera.xml` (full Tetris permissions)
- `/system_ext/etc/sysconfig/nothing-hiddenapi-package-allowlist.xml` (hidden API allowlist for `UFSService`)
- `/system_ext/lib64/libofflineproc_jni.so` & `libofflineproc_jni_aidl.so`
- **Auto-copied only if missing on target ROM (`customize.sh`):**
  `libgralloc_extra_sys.so`, `libmtkisp_metadata_sys.so`, `libsf_cpupolicy.so`, `libged_sys.so`, `vendor.mediatek.hardware.camera.isphal-V1-ndk.so`, `vendor.mediatek.hardware.camera.isphal@1.0.so`, `vendor.mediatek.hardware.camera.atms@1.0.so`
- `post-fs-data.sh` + `service.sh`:
  - Safely **appends** `com.nothing.camera` to `vendor.camera.aux.packagelist` (enables logical dual-cam Portrait mode without overwriting ROM entries)
  - One-time `cmd package compile -m speed -f com.nothing.camera` for smooth UI/capture
- `system.prop`: `ro.product.camera.livephoto.support=3`, `ro.vendor.mtk_camera_app_version=3`
- `sepolicy.rule`: Grants `priv_app` minimal access to `vendor_hal_noth_camera_service`, `vendor_hal_camera_default`, `mtk_hal_isphal_service`, `mtk_hal_atms_service`, `mtk_hal_camera`, and graphics/dmabuf HALs on ROMs where `cmf_port` is not mapped to `platform_app`.

## Install
1. Flash `NTCamera_CMF_Phone1_v1.0.zip` in **Magisk / KernelSU / APatch / FolkPatch**.
2. Reboot.
3. Grant camera/mic/location permissions when prompted.

## Known Notes
- If your ROM has a **PowerKeeper / per-app FPS cap**, disable it for `com.nothing.camera` if `1080p60` feels capped at 30 fps.
- The app itself runs normally after install; root is only needed to mount it into `/system_ext` (and apply `sepolicy.rule` + `resetprop`).
- **Disclaimer:** Won't work properly on non-CMF Phone 1 hardware or ROMs missing Nothing's `/vendor` camera blobs.

## Contributors
- **[@maximumchar](https://github.com/maximumchar)** — Project owner, device testing, and logs.
- **Antigravity (Google DeepMind)** — Smali patches, native dependency & SELinux packaging, and documentation.
