# Needed stuff
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)

# Inherit some common CM stuff.
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Call device specific makefile
$(call inherit-product, device/alcatel/yaris_xl/lineage_yaris_xl.mk)

LOCAL_PATH := device/alcatel/yaris_xl

# Common CM stuff
CM_BUILD := yaris_xl

$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

## Device identifier. This must come after all inclusions
PRODUCT_NAME := lineage_yaris_xl
PRODUCT_DEVICE := yaris_xl
PRODUCT_BRAND := TCT
PRODUCT_MANUFACTURER := TCT
ifeq ($(YARIS_DUALSIM),true)
PRODUCT_MODEL := ALCATEL ONE TOUCH 7041D
else
PRODUCT_MODEL := ALCATEL ONE TOUCH 7041X
endif

# Boot animation
TARGET_SCREEN_HEIGHT := 854
TARGET_SCREEN_WIDTH := 480

# Release name
ifeq ($(YARIS_DUALSIM),true)
PRODUCT_RELEASE_NAME := 7041D
else
PRODUCT_RELEASE_NAME := 7041X
endif

# Root options
WITH_SU := true
