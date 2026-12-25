LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),yaris_xl)

# Prebuilt kernel -> $(PRODUCT_OUT)/kernel (needed by tools/bootimg.mk and by
# the recovery-from-boot patch that goes into system.img).
# One-line recipe on purpose: no tab characters needed.
$(PRODUCT_OUT)/kernel: $(TARGET_PREBUILT_KERNEL) ; mkdir -p $(dir $@) && cp -f $< $@

include $(call all-makefiles-under,$(LOCAL_PATH))
endif