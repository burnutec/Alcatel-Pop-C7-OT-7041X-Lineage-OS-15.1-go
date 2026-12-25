#!/bin/bash
cd ../../../..
cd system/core
patch -p1 < ../../device/alcatel/yaris_xl/patches/0001-Remove-CAP_SYS_NICE-from-surfaceflinger.patch
patch -p1 < ../../device/alcatel/yaris_xl/patches/earlysuspend.patch
patch -p1 < ../../device/alcatel/yaris_xl/patches/0004-libnetutils-add-MTK-bits-ifc_ccmni_md_cfg.patch
patch -p1 < ../../device/alcatel/yaris_xl/patches/0001-liblog-Add-__xlog_buf_printf.patch
cd ../..
cd bionic
patch -p1 < ../device/alcatel/yaris_xl/patches/0002-Apply-LIBC-version-to-__pthread_gettid.patch
cd ..
cd hardware/ril
patch -p1 < ../../device/alcatel/yaris_xl/patches/0003-BOARD_PROVIDES_RILD.patch
cd ../..
cd hardware/interfaces
patch -p1 < ../../device/alcatel/yaris_xl/patches/sensor.patch
cd ../..
