#!/system/bin/sh
# yaris_xl: the MT6582 NVRAM area is a raw region of the eMMC (no numbered partition on the 3.10 kernel).
# MTK libnvram/nvram_daemon expect /dev/block/platform/mtk-msdc.0/by-name/nvram (or /dev/nvram).
# Region verified against the stock scatter: start 0x400000, size 0x500000.
L=/dev/block/loop7
B=/dev/block/platform/mtk-msdc.0/by-name
losetup -o 4194304 -S 5242880 $L /dev/block/mmcblk0 || { log -t yaris_nvram "losetup failed"; exit 1; }
mkdir -p $B
ln -sf $L $B/nvram
ln -sf $L /dev/nvram
chown root:system $L
chmod 0660 $L
log -t yaris_nvram "NVRAM region mapped to $L"
