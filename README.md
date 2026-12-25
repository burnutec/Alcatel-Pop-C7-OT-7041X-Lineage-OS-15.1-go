# Android 8.1 Go (LineageOS 15.1) for Alcatel One Touch Pop C7

This project puts Android 8.1 Go on the Alcatel Pop C7 **OT-7041X** and **OT-7041D** (yaris_xl).
MT6582, 1 GB RAM (7041D: 512 MB), 480x854, kernel 3.10 with a ported Mali-400 r8p0 GPU driver.

## Status

The 7041X is fully usable as a daily phone. The 7041D runs the same ROM with SIM 1 only.

### Milestones

**2026.11.24**
* Boots, boot animation plays.
* Screen unlock, capacitive keys work, with backlight.
* Apps stay open.
* Wi-Fi connects.
* Wi-Fi has its own MAC and loads web pages.

**2026.11.25**
* RIL, baseband, IMEI.
* Microphone as sound input device.

**2026.12.09**
* Bluetooth.
* Accelerometer, screen rotation.

**2026.12.13**
* Powered-off charging.
* Loudspeaker, ringer.
* Volume keys.
* Standby fix: no reboot when woken after a few minutes.

**2026.12.24**
* Rear camera (OV5648) with autofocus and LED flash. Picture orientation fixed.
* GPS works (crash every minute fixed).
* Vibration (short haptics now noticeable).
* Light and proximity sensors (auto-brightness, screen off during calls).
* MTP and PTP file transfer.
* Hybrid boot animation: the original Alcatel intro turning into LineageOS.
* Calls on 2G, both directions.

**2026.12.25**
* SD card detected; can be used as portable or as internal (adoptable) storage.
* zram swap (512 MB) and a working low-memory killer: several apps stay in memory.
* Mobile data APN for One Hungary (ex-Vodafone / ex-DIGI SIMs) built in.
* Video recording capped at 480p (software encoder, matches the screen).
* OT-7041D support (own package).

### Known limits

* **3G**: the phone is 3G/2G only. Where 3G networks are shut down, only 2G (calls, SMS, slow data) is left.
* **7041D**: SIM slot 2 does not work (second IMEI is not read correctly). Use slot 1.
* **SD card**: no hot-plug. A card inserted while the phone is on is seen after a reboot (the slot is under the battery anyway).
* **Adopted SD card**: it is encrypted and tied to this phone. Removing it or resetting the phone loses the apps and data on it.
* **Front camera**: support dropped (0.3 MP, not worth it).
* **3.5mm jack**: headphone detection is not fully reliable.
* **FM radio**: not tested.
* **A-GPS (SUPL)**: inactive; GPS works standalone, so the first fix takes a few minutes.
* **Video**: no hardware encoder (the MediaTek one crashes on Oreo); recording is limited to 480p.
* **GApps**: not recommended; there is too little storage and RAM. Use F-Droid, Aurora Store, NewPipe and similar apps instead.

## Downloads

See **Releases**. There are two packages, one per model:

| Package | For | Notes |
|---|---|---|
| `LOS15.1-Go_7041X_single-SIM` | OT-7041X | 1 GB RAM |
| `LOS15.1-Go_7041D_SIM1-only` | OT-7041D | 512 MB RAM, dual-SIM model, only SIM 1 works |

**Never flash the package of the other model.** Each package contains its model's own preloader (RAM setup). The wrong one can leave the phone unable to boot.

## Before flashing: back up your phone

The packages do **not** contain these partitions: `PRO_INFO`, `NVRAM`, `PROTECT_F`, `PROTECT_S`, `MOBILE_INFO`, `SECCFG`.
They hold **your** phone's IMEI, Wi-Fi/Bluetooth MAC addresses and radio calibration. Every phone has its own, so never use files from someone else's phone.

1. With the phone on its current ROM, make a full readback in SP Flash Tool (or WwR MTK). At minimum: PRO_INFO, NVRAM, PROTECT_F, PROTECT_S, MOBILE_INFO, SECCFG. A full flash readback is best.
2. Keep that readback somewhere safe. It is the only copy of your IMEI and your only way back to stock.

If you skip this, the phone ends up with no IMEI and no mobile network.

## Flashing (SP Flash Tool)

The partition layout differs from stock (bigger recovery, vendor partition in custpack), so the package has to be flashed with **Format All + Download**.

1. Unpack the package for your model.
2. Copy your own backed-up files into the package folder, under the names the scatter expects: `pro_info.bin`, `nvram.bin`, `protect_f.bin`, `protect_s.bin`, `mobile_info.img`, `seccfg.bin`.
3. Load the scatter file in SP Flash Tool and choose **Format All + Download**.
4. Click Download, then connect the phone switched off, battery in.
5. The first boot takes 3–5 minutes, and the phone is slow for the first 10–15 minutes while apps are optimized.

Recovery: TWRP 2.8.2.0 is included in the package.

## Building

Base: LineageOS 15.1. Device tree derived from daniel_hk's Huawei Honor 3C (h30u10) Oreo tree.

```
repo init -u https://github.com/LineageOS/android.git -b lineage-15.1
repo sync
```

Add this device tree as `device/alcatel/yaris_xl` and the vendor blobs as `vendor/alcatel/yaris_xl`, then apply the source patches (MTK and Go fixes for bionic, system/core, frameworks, hardware):

```
cd device/alcatel/yaris_xl/patches && ./apply-patches.sh
```

Re-run `apply-patches.sh` after every `repo sync`.

OT-7041X:
```
source build/envsetup.sh && lunch lineage_yaris_xl-userdebug
mka systemimage vendorimage
```

OT-7041D (dual-SIM model):
```
source build/envsetup.sh && lunch lineage_yaris_xl-userdebug
YARIS_DUALSIM=true mka systemimage vendorimage
```

The kernel is built separately (see the kernel repository):
```
make ARCH=arm CROSS_COMPILE=arm-linux-androideabi- yaris_defconfig
make ARCH=arm CROSS_COMPILE=arm-linux-androideabi- -j$(nproc) zImage
```

## Source

* Device tree: this repository
* Kernel (3.10): `android_kernel_alcatel_yaris_xl`
* Vendor blobs: `proprietary_vendor_alcatel_yaris_xl`

## Credits

* **daniel_hk**, for the Huawei Honor 3C (h30u10) Oreo device tree and MT6582 patches this port is based on
* **LineageOS** team
* **MediaTek** and **Alcatel (TCL)**, for the original kernel sources and firmware
* Testing, reverse engineering and a lot of flashing: burnutec
