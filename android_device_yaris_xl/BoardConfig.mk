LOCAL_PATH := device/alcatel/yaris_xl
USE_CAMERA_STUB := true

# Board
TARGET_BOARD_PLATFORM := mt6582
MTK_BOARD_PLATFORMS := mt6582
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
ARCH_ARM_HAVE_VFP := true
TARGET_CPU_SMP := true
TARGET_ARCH := arm
ARCH_ARM_HAVE_NEON := true
TARGET_NO_BOOTLOADER := true
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_ARCH_VARIANT_CPU := cortex-a7
TARGET_CPU_VARIANT:= cortex-a7
TARGET_CPU_MEMCPY_OPT_DISABLE := true

# Storage allocations
# Alcatel 7041X (yaris_xl) - repartitioned layout, see dumchar/EBR kit
# bootimg/recovery are 0x600000 on this device (unchanged from stock)
BOARD_BOOTIMAGE_PARTITION_SIZE := 6291456
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 6291456
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 1073741824
BOARD_USERDATAIMAGE_PARTITION_SIZE := 2419064832
BOARD_CACHEIMAGE_PARTITION_SIZE := 134217728
# custpack partition repurposed as /vendor
BOARD_VENDORIMAGE_PARTITION_SIZE := 132120576
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_FLASH_BLOCK_SIZE := 131072

# kernel stuff
MTK_PLATFORM := mt6582
MTK_PROJECT := yaris_xl
# Kernel: use a separately built zImage if present (MTK 3.4 KK trees use the
# legacy makeMtk layout and don't build inline), otherwise build inline.

# Kernel: always prebuilt (MTK 3.4 KK trees use the legacy makeMtk layout and
# are built separately). No TARGET_KERNEL_SOURCE, so Lineage never tries inline.
TARGET_PREBUILT_KERNEL := device/alcatel/yaris_xl/prebuilt/zImage

BOARD_KERNEL_CMDLINE := androidboot.hardware=yaris_xl
BOARD_MKBOOTIMG_ARGS := --kernel_offset 0x00008000 --ramdisk_offset 0x02000000 --tags_offset 0x00000100
BOARD_KERNEL_BASE := 0x10000000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_IMAGE_NAME := zImage
BOARD_CUSTOM_BOOTIMG_MK := $(LOCAL_PATH)/tools/bootimg.mk
# Fstab for TWRP
#TARGET_RECOVERY_FSTAB := $(LOCAL_PATH)/rootdir/root/twrp.fstab

# Fstab for building
TARGET_RECOVERY_FSTAB := $(LOCAL_PATH)/rootdir/root/recovery.fstab

# Recovery doesn't fit in 6 MiB (Lineage recovery is ~10 MiB) and isn't needed:
# images are flashed with SP Flash Tool. Keep the stock recovery on the device.
TARGET_NO_RECOVERY := true

# Deodex
WITH_DEXPREOPT := false
DISABLE_DEXPREOPT := true

# Block based ota
BLOCK_BASED_OTA := false

#ANDROID_COMPILE_WITH_JACK := false
#DEFAULT_JACK_ENABLED=false

# Bluetooth
BOARD_HAVE_BLUETOOTH := true
BOARD_HAVE_BLUETOOTH_MTK := true
BOARD_BLUETOOTH_DOES_NOT_USE_RFKILL := true
BOARD_BLUETOOTH_BDROID_BUILDCFG_INCLUDE_DIR := $(LOCAL_PATH)/bluetooth

# OpenGL
USE_OPENGL_RENDERER:= true

# RIL
ifeq ($(YARIS_DUALSIM),true)
SIM_COUNT := 2
else
SIM_COUNT := 1
endif
BOARD_PROVIDES_RILD := true
BOARD_PROVIDES_LIBRIL := true
TARGET_SPECIFIC_HEADER_PATH := device/alcatel/yaris_xl/include

# WiFi
BOARD_WLAN_DEVICE := MediaTek
WPA_SUPPLICANT_VERSION := VER_0_8_X
BOARD_HOSTAPD_DRIVER := NL80211
BOARD_HOSTAPD_PRIVATE_LIB := lib_driver_cmd_mt66xx
BOARD_WPA_SUPPLICANT_DRIVER := NL80211
BOARD_WPA_SUPPLICANT_PRIVATE_LIB := lib_driver_cmd_mt66xx
WIFI_DRIVER_FW_PATH_PARAM := /dev/wmtWifi
WIFI_DRIVER_FW_PATH_AP := AP
WIFI_DRIVER_FW_PATH_STA := STA
WIFI_DRIVER_FW_PATH_P2P := P2P
WIFI_DRIVER_STATE_CTRL_PARAM := /dev/wmtWifi
WIFI_DRIVER_STATE_ON := 1
WIFI_DRIVER_STATE_OFF := 0

# NINJA is enabled for fasted building
# Set 'false' to disable use NINJA
USE_NINJA := true

# Recovery allowed devices
TARGET_OTA_ASSERT_DEVICE := 7041X,7041D,yaris_xl,YARISXL
# Malloc
MALLOC_SVELTE := true

# MTK Hardware
BOARD_USES_MTK_HARDWARE := true
BOARD_HAS_MTK_HARDWARE := true
MTK_HARDWARE := true

# FRAMEWORK WITH OUT SYNC
TARGET_RUNNING_WITHOUT_SYNC_FRAMEWORK := true

# Use half res bootanimation to speed up first boot sequence
TARGET_BOOTANIMATION_HALF_RES := true

# Fonts
EXTENDED_FONT_FOOTPRINT := true

TARGET_SYSTEM_PROP := $(LOCAL_PATH)/system.prop
TARGET_HAS_EARLYSUSPEND := true

# Camera
TARGET_HAS_LEGACY_CAMERA_HAL1 := true
TARGET_USES_NON_TREBLE_CAMERA := true
NEEDS_LEGACY_CAMERA_HAL1_DYN_NATIVE_HANDLE := true

TARGET_USERIMAGES_USE_EXT4 := true


# SELinux
#BOARD_SEPOLICY_DIRS += \
#    device/alcatel/yaris_xl/sepolicy


# Hack for build
$(shell mkdir -p $(OUT)/obj/KERNEL_OBJ/usr)

# yaris_xl: per-library shims (global LD_PRELOAD breaks Mali r8p0)
TARGET_LD_SHIM_LIBS := /system/lib/libdpframework.so|libshim.so:/system/lib/libMtkOmxAdpcmDec.so|libshim.so:/system/lib/libMtkOmxAdpcmEnc.so|libshim.so:/system/lib/libMtkOmxAlacDec.so|libshim.so:/system/lib/libMtkOmxFlacDec.so|libshim.so:/system/lib/libMtkOmxG711Dec.so|libshim.so:/system/lib/libMtkOmxGsmDec.so|libshim.so:/system/lib/libMtkOmxMp3Dec.so|libshim.so:/system/lib/libMtkOmxRawDec.so|libshim.so:/system/lib/libMtkOmxVorbisEnc.so|libshim.so:/system/lib/hw/camera.default.so|libshim.so:/system/lib/hw/camera.mt6582.so|libshim.so:/system/lib/lib3a.so|libshim.so:/system/lib/lib3a_sample.so|libshim.so:/system/lib/libMtkOmxVdec.so|libshim.so:/system/lib/libcam.camadapter.so|libshim.so:/system/lib/libcam.campipe.so|libshim.so:/system/lib/libcam.camshot.so|libshim.so:/system/lib/libcam.device1.so|libshim.so:/system/lib/libcam.exif.so|libshim.so:/system/lib/libcam.halsensor.so|libshim.so:/system/lib/libcam.paramsmgr.so|libshim.so:/system/lib/libcam.utils.so|libshim.so:/system/lib/libcam1client.so|libshim.so:/system/lib/libcam_platform.so|libshim.so:/system/lib/libcam_utils.so|libshim.so:/system/lib/libcamalgo.so|libshim.so:/system/lib/libcamdrv.so|libshim.so:/system/lib/libcameracustom.so|libshim.so:/system/lib/libfeatureio.so|libshim.so:/system/lib/libimageio.so|libshim.so:/system/lib/libimageio_plat_drv.so|libshim.so:/system/lib/libmtk_mmutils.so|libshim.so:/system/xbin/mnld|libshim.so:/system/bin/mtk_agpsd|libshim.so

# Boot animation: stock Alcatel intro -> teal -> LineageOS
TARGET_BOOTANIMATION := device/alcatel/yaris_xl/bootanimation/bootanimation.zip
