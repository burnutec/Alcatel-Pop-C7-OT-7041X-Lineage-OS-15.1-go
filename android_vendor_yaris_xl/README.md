# android_vendor_alcatel_yaris_xl

Proprietary files (blobs) for the Alcatel One Touch Pop C7 (OT-7041X / OT-7041D) LineageOS 15.1 build.

The blobs themselves are **not** in this repository: they belong to MediaTek, Alcatel (TCL) and Huawei.
This folder holds the makefiles and, for every `proprietary/...` folder, a `filelist.txt` naming the files that have to be placed there.

Put this repository at `vendor/alcatel/yaris_xl` in your LineageOS 15.1 source tree, fill the `proprietary/` folders as described below, then build.

## Where the blobs come from

The ROM uses two blob sources:

1. **Huawei Honor 3C (H30-U10) Oreo vendor files**: almost everything. From daniel_hk's public H30 Oreo vendor repository (`android_vendor_huawei_h30u10`, Oreo branch), copy its `proprietary/` folders.
   That covers the camera stack (`libcam*`, `lib3a*`, `libcameracustom.so`, `camera.mt6582.so`), graphics (Mali EGL, gralloc, hwcomposer), audio HAL, OMX decoders, MTK daemons, and the connectivity firmware (`WMT_SOC.cfg`, Wi-Fi, `ROMv1_patch_*`, `mt6627/` FM files).
2. **Alcatel 7041X stock ROM** (Android 4.2.2): only the modem, which must match the phone's radio. From your own phone's SP Flash Tool readback:
   * `custpack.img` → `/modem/modem_1_wg_n.img`: place it as **both** `proprietary/etc/firmware/modem_1_wg_n.img` and `proprietary/etc/firmware/modem.img` (replacing the H30 `modem.img`, which is for a different phone)
   * `system.img` → `/etc/firmware/catcher_filter_1_wg_n.bin`: the modem's log filter, matching the Alcatel modem (replaces the H30 one)

   The modem is the same type in 7041X and 7041D stock ROMs (MOLY.WR8, dual-SIM capable). The tested one is the 7041X version (`MOLY.WR8.W1315.MD.WG.MP.V7.P63`, 5,133,764 bytes).

Each `filelist.txt` lists the files for its folder.

### Reading files out of the stock dump

The readback images (`system.img`, `custpack.img`) are plain ext4 images:

* **Windows**: 7-Zip opens them directly; copy the files out.
* **Linux/WSL**: `debugfs -R "dump /etc/firmware/catcher_filter_1_wg_n.bin catcher_filter_1_wg_n.bin" system.img`

## Do NOT add

* `libMtkOmxVenc.so` (MediaTek hardware video encoder): it crashes the media codec service on Oreo, and the device tree's codec lists no longer reference it. Video recording uses the Android software encoder.

## Required patch: camera autofocus

The H30 `libcameracustom.so` has no lens entry for the Pop C7's OV5648 sensor, so autofocus stays disabled. One 4-byte change fixes it: lens table entry 2 gets sensor ID `0x5648` instead of `0x8865` (a sensor the C7 doesn't have; the entry already uses the FM50AF motor driver, as the C7 does).

Original file md5: `4944513249e9460c126eabe880a3742c`

```
cd vendor/alcatel/yaris_xl/proprietary/lib
md5sum libcameracustom.so          # must print 4944513249e9460c126eabe880a3742c
printf '\x48\x56\x00\x00' | dd of=libcameracustom.so bs=1 seek=$((0x49c39c)) conv=notrunc
md5sum libcameracustom.so          # must now print 71ed48c6860d34b920517f2b4357d52e
```

If the first md5 differs, you have a different version of the library: don't patch it blindly.

## Notes

* `proprietary/etc/mtk_omx_core.cfg` still names `libMtkOmxVenc.so`. That is harmless: the codec is never listed to Android, so it's never loaded.
* Most blobs end up in `/system`. Only `proprietary/vendor/...` goes to the vendor partition (the repartitioned custpack).
