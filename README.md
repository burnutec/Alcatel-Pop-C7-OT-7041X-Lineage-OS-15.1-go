Android 8.1 Go (LineageOS 15.1) for Alcatel One Touch Pop C7

This project puts Android 8.1 Go on the Alcatel Pop C7 OT-7041X and OT-7041D (yaris_xl). MT6582, 1 GB RAM (7041D: 512 MB), 480x854, kernel 3.10 with a ported Mali-400 r8p0 GPU driver.

Status

The 7041X is fully usable as a daily phone. The 7041D runs the same ROM with SIM 1 only.

Milestones

2026.11.24

Boots, boot animation plays.
Screen unlock, capacitive keys work, with backlight.
Apps stay open.
Wi-Fi connects.
Wi-Fi has its own MAC and loads web pages.

2026.11.25

RIL, baseband, IMEI.
Microphone as sound input device.

2026.12.09

Bluetooth.
Accelerometer, screen rotation.

2026.12.13

Powered-off charging.
Loudspeaker, ringer.
Volume keys.
Standby fix: no reboot when woken after a few minutes.

2026.12.24

Rear camera (OV5648) with autofocus and LED flash. Picture orientation fixed.
GPS works (crash every minute fixed).
Vibration (short haptics now noticeable).
Light and proximity sensors (auto-brightness, screen off during calls).
MTP and PTP file transfer.
Hybrid boot animation: the original Alcatel intro turning into LineageOS.
Calls on 2G, both directions.

2026.12.25

SD card detected; can be used as portable or as internal (adoptable) storage.
zram swap (512 MB) and a working low-memory killer: several apps stay in memory.
Mobile data APN for One Hungary (ex-Vodafone / ex-DIGI SIMs) built in.
Video recording capped at 480p (software encoder, matches the screen).
OT-7041D support (own package).

Known limits
3G: the phone is 3G/2G only. Where 3G networks are shut down, only 2G (calls, SMS, slow data) is left.
7041D: SIM slot 2 does not work (second IMEI is not read correctly). Use slot 1.
SD card: no hot-plug. A card inserted while the phone is on is seen after a reboot (the slot is under the battery anyway).
Adopted SD card: it is encrypted and tied to this phone. Removing it or resetting the phone loses the apps and data on it.
Front camera: support dropped (0.3 MP, not worth it).
3.5mm jack: headphone detection is not fully reliable.
FM radio: not tested.
A-GPS (SUPL): inactive; GPS works standalone, so the first fix takes a few minutes.
Video: no hardware encoder (the MediaTek one crashes on Oreo); recording is limited to 480p.
GApps: not recommended; there is too little storage and RAM. Use F-Droid, Aurora Store, NewPipe and similar apps instead.

Credits:
