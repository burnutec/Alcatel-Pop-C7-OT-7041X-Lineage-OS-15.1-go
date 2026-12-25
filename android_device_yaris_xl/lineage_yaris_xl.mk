# Copyright (C) 2013 The Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

LOCAL_PATH := device/alcatel/yaris_xl


$(call inherit-product, frameworks/native/build/phone-xhdpi-1024-dalvik-heap.mk)

# Android Go (8.1) - 1GB RAM device
$(call inherit-product-if-exists, build/target/product/go_defaults.mk)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.config.low_ram=true \
    ro.lmk.critical_upgrade=true \
    ro.lmk.upgrade_pressure=40 \
    ro.lmk.downgrade_pressure=60 \
    ro.lmk.kill_heaviest_task=false \
    dalvik.vm.jit.codecachesize=0 \
    ro.config.max_starting_bg=4 \
    config.disable_cameraservice=false

DEVICE_PACKAGE_OVERLAYS := \
    device/alcatel/yaris_xl/overlay

# Permissions
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.bluetooth_le.xml:system/etc/permissions/android.hardware.bluetooth_le.xml \
    frameworks/native/data/etc/android.hardware.bluetooth.xml:system/etc/permissions/android.hardware.bluetooth.xml \
    frameworks/native/data/etc/android.hardware.location.gps.xml:system/etc/permissions/android.hardware.location.gps.xml \
    frameworks/native/data/etc/android.hardware.faketouch.xml:system/etc/permissions/android.hardware.faketouch.xml \
    frameworks/native/data/etc/android.software.midi.xml:system/etc/permissions/android.software.midi.xml \
    frameworks/native/data/etc/android.software.sip.voip.xml:system/etc/permissions/android.software.sip.voip.xml \
    frameworks/native/data/etc/handheld_core_hardware.xml:system/etc/permissions/handheld_core_hardware.xml \
    packages/wallpapers/LivePicker/android.software.live_wallpaper.xml:system/etc/permissions/android.software.live_wallpaper.xml \
    frameworks/native/data/etc/android.hardware.sensor.accelerometer.xml:system/etc/permissions/android.hardware.sensor.accelerometer.xml \
    frameworks/native/data/etc/android.hardware.sensor.compass.xml:system/etc/permissions/android.hardware.sensor.compass.xml \
    frameworks/native/data/etc/android.hardware.sensor.gyroscope.xml:system/etc/permissions/android.hardware.sensor.gyroscope.xml \
    frameworks/native/data/etc/android.hardware.sensor.light.xml:system/etc/permissions/android.hardware.sensor.light.xml \
    frameworks/native/data/etc/android.hardware.sensor.proximity.xml:system/etc/permissions/android.hardware.sensor.proximity.xml \
    frameworks/native/data/etc/android.hardware.telephony.gsm.xml:system/etc/permissions/android.hardware.telephony.gsm.xml \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.distinct.xml:system/etc/permissions/android.hardware.touchscreen.multitouch.distinct.xml \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:system/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.xml:system/etc/permissions/android.hardware.touchscreen.multitouch.xml \
    frameworks/native/data/etc/android.hardware.touchscreen.xml:system/etc/permissions/android.hardware.touchscreen.xml \
    frameworks/native/data/etc/android.hardware.usb.accessory.xml:system/etc/permissions/android.hardware.usb.accessory.xml \
    frameworks/native/data/etc/android.hardware.wifi.direct.xml:system/etc/permissions/android.hardware.wifi.direct.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:system/etc/permissions/android.hardware.wifi.xml

# GPS
PRODUCT_COPY_FILES += \
     device/alcatel/yaris_xl/rootdir/system/etc/agps_profiles_conf2.xml:system/etc/agps_profiles_conf2.xml

PRODUCT_PACKAGES += \
    android.hardware.gnss@1.0-impl \
    gps.mt6582

# GPS force mode
PRODUCT_PROPERTY_OVERRIDES += \
    persist.force.gps.mode=gnss

# Media
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/media_profiles.xml:system/etc/media_profiles.xml \
    $(LOCAL_PATH)/configs/media_codecs.xml:system/etc/media_codecs.xml \
    $(LOCAL_PATH)/configs/media_codecs_performance.xml:system/etc/media_codecs_performance.xml \
    $(LOCAL_PATH)/configs/audio_policy.conf:system/etc/audio_policy.conf \
    frameworks/av/media/libstagefright/data/media_codecs_google_audio.xml:system/etc/media_codecs_google_audio.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_telephony.xml:system/etc/media_codecs_google_telephony.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_video_le.xml:system/etc/media_codecs_google_video_le.xml

# Thermal
PRODUCT_COPY_FILES += \
     device/alcatel/yaris_xl/rootdir/system/etc/thermal/thermal.conf:system/etc/.tp/thermal.conf \
     device/alcatel/yaris_xl/rootdir/system/etc/thermal/.ht120.mtc:system/etc/.tp/.ht120.mtc \
     device/alcatel/yaris_xl/rootdir/system/etc/thermal/thermal.off.conf:system/etc/.tp/thermal.off.conf

# Keylayout
PRODUCT_COPY_FILES += \
    device/alcatel/yaris_xl/rootdir/system/usr/keylayout/mtk-kpd.kl:system/usr/keylayout/mtk-kpd.kl

# Hostapd
PRODUCT_COPY_FILES += \
    device/alcatel/yaris_xl/rootdir/system/etc/hostapd/hostapd_default.conf:system/etc/hostapd/hostapd_default.conf \
    device/alcatel/yaris_xl/rootdir/system/etc/hostapd/hostapd.accept:system/etc/hostapd/hostapd.accept \
    device/alcatel/yaris_xl/rootdir/system/etc/hostapd/hostapd.deny:system/etc/hostapd/hostapd.deny
	
PRODUCT_TAGS += dalvik.gc.type-precise

# RAMDISK
PRODUCT_COPY_FILES += \
    device/alcatel/yaris_xl/rootdir/root/init.yaris_xl_common.rc:root/init.yaris_xl_common.rc \
    device/alcatel/yaris_xl/rootdir/root/sbin/multi_init:root/sbin/multi_init \
    device/alcatel/yaris_xl/rootdir/root/init.protect.rc:root/init.protect.rc \
    device/alcatel/yaris_xl/rootdir/root/fstab.yaris_xl:root/fstab.yaris_xl \
    device/alcatel/yaris_xl/rootdir/root/init.modem.rc:root/init.modem.rc \
    device/alcatel/yaris_xl/rootdir/root/factory_init.rc:root/factory_init.rc \
    device/alcatel/yaris_xl/rootdir/root/ueventd.yaris_xl.rc:root/ueventd.yaris_xl.rc \
    device/alcatel/yaris_xl/rootdir/root/init.yaris_xl.usb.rc:root/init.yaris_xl.usb.rc \
    device/alcatel/yaris_xl/rootdir/root/init.yaris_xl.rc:root/init.yaris_xl.rc \
    device/alcatel/yaris_xl/rootdir/root/init.debug_adb.rc:root/init.debug_adb.rc \
    device/alcatel/yaris_xl/rootdir/root/init.mt6582.rc:root/init.mt6582.rc \
    device/alcatel/yaris_xl/rootdir/root/ueventd.yaris_xl.rc:root/ueventd.mt6582.rc


PRODUCT_PACKAGES += \
    audio.a2dp.default \
    audio.usb.default \
    audio.r_submix.default \
    libaudio-resampler \
    tinymix \
    android.hardware.audio@2.0-impl \
    android.hardware.audio.effect@2.0-impl


# Bluetooth
PRODUCT_PACKAGES += \
    android.hardware.bluetooth@1.0-impl \
    android.hardware.bluetooth@1.0-service

# Bootanimation
TARGET_BOOTANIMATION_MULTITHREAD_DECODE := true

# Lights
PRODUCT_PACKAGES += \
    android.hardware.light@2.0-impl \
    android.hardware.light@2.0-service

# FMRadio
#PRODUCT_PACKAGES += \
#	FMRadio

# Display
PRODUCT_PACKAGES += \
    libion

# Wifi
PRODUCT_PACKAGES += \
    android.hardware.wifi@1.0-service \
    wificond \
    libwpa_client \
    hostapd \
    wpa_supplicant \
    wpa_supplicant.conf

# Graphics
PRODUCT_PACKAGES += \
    android.hardware.graphics.allocator@2.0-service \
    android.hardware.graphics.allocator@2.0-impl \
    android.hardware.graphics.mapper@2.0-impl \
    android.hardware.graphics.composer@2.1-impl \
    android.hardware.graphics.composer@2.1-service \
    android.hardware.renderscript@1.0-impl \
    libui_ext \
    libgui_ext

# Camera HAL (rear ov5648 only)
PRODUCT_PACKAGES += \
    cameraserver \
    android.hardware.camera.provider@2.4-impl-legacy \
    libcam.client \
    libcam.utils.sensorlistener \
    Snap

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.camera.flash-autofocus.xml:system/etc/permissions/android.hardware.camera.flash-autofocus.xml

# Vibrator
PRODUCT_PACKAGES += \
    android.hardware.vibrator@1.0-impl \
    android.hardware.vibrator@1.0-service

# Power
PRODUCT_PACKAGES += \
    android.hardware.power@1.0-impl \
    android.hardware.power@1.0-service


PRODUCT_PACKAGES += \
    librs_jni \
    com.android.future.usb.accessory \
    android.hardware.usb@1.0-service

# Sensors
PRODUCT_PACKAGES += \
    android.hardware.sensors@1.0-impl \
    android.hardware.sensors@1.0-service \
    sensors.yaris_xl

# Memtrack
PRODUCT_PACKAGES += \
    android.hardware.memtrack@1.0-impl \
    android.hardware.memtrack@1.0-service

# Keymaster
PRODUCT_PACKAGES += \
    android.hardware.keymaster@3.0-impl \

# Seccomp
PRODUCT_COPY_FILES += \
     $(LOCAL_PATH)/seccomp_policy/mediacodec.policy:$(TARGET_COPY_OUT_VENDOR)/etc/seccomp_policy/mediacodec.policy

PRODUCT_COPY_FILES += \
     $(LOCAL_PATH)/configs/_hals.conf:$(TARGET_COPY_OUT_VENDOR)/etc/sensors/_hals.conf

# Files rescued from the stock custpack partition
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/custpack/plmn-list.conf:system/etc/plmn-list.conf \
    $(LOCAL_PATH)/configs/custpack/md_config_raw:$(TARGET_COPY_OUT_VENDOR)/etc/md_config_raw \
    $(LOCAL_PATH)/configs/custpack/agps_profiles_conf.xml:system/etc/agps_profiles_conf.xml \
    $(LOCAL_PATH)/configs/custpack/isdm_KeypadLayout.kl:system/usr/keylayout/isdm_KeypadLayout.kl


# yaris_xl bring-up fixes (must come BEFORE the vendor blobs so these win)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/prebuilt/fixes/system/bin/ccci_fsd:system/bin/ccci_fsd \
    $(LOCAL_PATH)/prebuilt/fixes/system/bin/yaris_wifimac.sh:system/bin/yaris_wifimac.sh \
    $(LOCAL_PATH)/prebuilt/fixes/system/bin/yaris_nvram.sh:system/bin/yaris_nvram.sh \
    $(LOCAL_PATH)/prebuilt/fixes/system/etc/init/yaris_nvram.rc:system/etc/init/yaris_nvram.rc \
    $(LOCAL_PATH)/prebuilt/fixes/system/etc/init/yaris_modem.rc:system/etc/init/yaris_modem.rc \
    $(LOCAL_PATH)/prebuilt/fixes/system/etc/init/yaris_wifimac.rc:system/etc/init/yaris_wifimac.rc \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/egl/libGLES_mali.so:$(TARGET_COPY_OUT_VENDOR)/lib/egl/libGLES_mali.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/hw/gralloc.mt6580.so:$(TARGET_COPY_OUT_VENDOR)/lib/hw/gralloc.mt6580.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/libdpframewor8.so:$(TARGET_COPY_OUT_VENDOR)/lib/libdpframewor8.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/libge8.so:$(TARGET_COPY_OUT_VENDOR)/lib/libge8.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/libgpu_aux.so:$(TARGET_COPY_OUT_VENDOR)/lib/libgpu_aux.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/libgralloc_extr8.so:$(TARGET_COPY_OUT_VENDOR)/lib/libgralloc_extr8.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/libgralloc_extra.so:$(TARGET_COPY_OUT_VENDOR)/lib/libgralloc_extra.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/libion_mt8.so:$(TARGET_COPY_OUT_VENDOR)/lib/libion_mt8.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/libion_ulit.so:$(TARGET_COPY_OUT_VENDOR)/lib/libion_ulit.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/libm8u.so:$(TARGET_COPY_OUT_VENDOR)/lib/libm8u.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/libmtk_drv8.so:$(TARGET_COPY_OUT_VENDOR)/lib/libmtk_drv8.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/libpq_prot.so:$(TARGET_COPY_OUT_VENDOR)/lib/libpq_prot.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/vendor.mediatek.hardware.mms@1.0_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib/vendor.mediatek.hardware.mms@1.0_vendor.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/vendor.mediatek.hardware.mms@1.1_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib/vendor.mediatek.hardware.mms@1.1_vendor.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/vendor.mediatek.hardware.mms@1.2_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib/vendor.mediatek.hardware.mms@1.2_vendor.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/vendor.mediatek.hardware.mms@1.3_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib/vendor.mediatek.hardware.mms@1.3_vendor.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/vendor.mediatek.hardware.mms@1.4_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib/vendor.mediatek.hardware.mms@1.4_vendor.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/vendor.mediatek.hardware.mms@1.5_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib/vendor.mediatek.hardware.mms@1.5_vendor.so \
    $(LOCAL_PATH)/prebuilt/fixes/vendor/lib/vendor.mediatek.hardware.pq@2.0_vendor.so:$(TARGET_COPY_OUT_VENDOR)/lib/vendor.mediatek.hardware.pq@2.0_vendor.so

PRODUCT_PACKAGES += \
    rild \
    libril

PRODUCT_PROPERTY_OVERRIDES += \
    ro.zygote.disable_gl_preload=true \
    ro.hardware.gralloc=mt6580

# call the proprietary setup
$(call inherit-product, vendor/alcatel/yaris_xl/yaris_xl-vendor.mk)

PRODUCT_PACKAGES += \
    charger \
    charger_res_images \
    libnl_2 \
    libtinyxml

PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := hdpi

PRODUCT_PACKAGES += \
    setup_fs \
    e2fsck

# GPS
PRODUCT_PACKAGES += \
    libcurl


PRODUCT_PACKAGES += \
    libshim

PRODUCT_PROPERTY_OVERRIDES += debug.hwui.use_buffer_age=false
PRODUCT_PROPERTY_OVERRIDES += persist.media.treble_omx=false

# Seccomp
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/seccomp_policy/mediacodec.policy:$(TARGET_COPY_OUT_VENDOR)/etc/seccomp_policy/mediacodec.policy

# Vendor Interface Manifest
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/manifest.xml:$(TARGET_COPY_OUT_VENDOR)/manifest.xml

PRODUCT_DEFAULT_PROPERTY_OVERRIDES := \
	ro.crypto.state=unencrypted \
	ro.mount.fs=EXT4 \
	ro.secure=0 \
	ro.allow.mock.location=1 \
	ro.debuggable=1 \
	persist.sys.usb.config = adb \
	persist.service.adb.enable=1 \
	persist.service.debuggable=1 \
	ro.zygote=zygote32 \
	camera.disable_zsl_mode=1 \
	dalvik.vm.dex2oat-Xms=64m \
	dalvik.vm.dex2oat-Xmx=512m \
	dalvik.vm.image-dex2oat-Xms=64m \
	dalvik.vm.image-dex2oat-Xmx=64m \
	ro.dalvik.vm.native.bridge=0 \
	camera.disable_zsl_mode=1

PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    pm.dexopt.first-boot=verify-at-runtime \
    pm.dexopt.boot=verify-at-runtime \
    pm.dexopt.install=interpret-only \
    pm.dexopt.bg-dexopt=speed-profile \
    pm.dexopt.ab-ota=speed-profile \
    pm.dexopt.nsys-library=speed \
    pm.dexopt.shared-apk=speed \
    pm.dexopt.forced-dexopt=speed \
    pm.dexopt.core-app=speed

PRODUCT_PROPERTY_OVERRIDES += \
    dalvik.vm.dex2oat-filter=speed \
    dalvik.vm.dex2oat-swap=false

#USE_CUSTOM_AUDIO_POLICY := 1


# Trust the build PC for adb from the first boot (file optional)
ifneq ($(wildcard device/alcatel/yaris_xl/adbkey.pub),)
PRODUCT_ADB_KEYS := device/alcatel/yaris_xl/adbkey.pub
endif

# Camera: AF motor permissions (boot ramdisk is not built from the tree)
PRODUCT_COPY_FILES += \
    device/alcatel/yaris_xl/rootdir/vendor/yaris_camera.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/yaris_camera.rc

# SIM variant: YARIS_DUALSIM=true -> 7041D (dual SIM), default -> 7041X (single SIM)
ifeq ($(YARIS_DUALSIM),true)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.telephony.sim.count=2 \
    persist.radio.multisim.config=dsds
else
PRODUCT_PROPERTY_OVERRIDES += \
    ro.telephony.sim.count=1 \
    persist.radio.multisim.config=ss
endif
