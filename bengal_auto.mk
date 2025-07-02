TARGET_NO_TELEPHONY := true

$(call inherit-product, device/qcom/bengal_2w/bengal_2w.mk)
PRODUCT_NAME := bengal_auto
PRODUCT_DEVICE := bengal_auto
PRODUCT_BRAND := qti
PRODUCT_MODEL := bengal_auto for arm64
TARGET_BOARD_SUFFIX := _auto
DEVICE_MANIFEST_FILE := device/qcom/bengal_2w/manifest.xml

# Kernel modules install path
#KERNEL_MODULES_INSTALL := dlkm
#KERNEL_MODULES_OUT := out/target/product/bengal_auto/$(KERNEL_MODULES_INSTALL)/lib/modules

# Enable I2S Feature
PRODUCT_PROPERTY_OVERRIDES += vendor.i2s.enable=true
# Disable RIL for modem-less target
PRODUCT_PROPERTY_OVERRIDES += ro.radio.noril=true

#Only enable adb-over-wifi on userdebug/eng builds
ifneq (,$(filter userdebug eng, $(TARGET_BUILD_VARIANT)))
PRODUCT_PROPERTY_OVERRIDES += service.adb.tcp.port = 5555
endif

# Property for SKU2
PRODUCT_PROPERTY_OVERRIDES += vendor.sku2.enable=true

PRODUCT_PACKAGES += \
    init.qcom.QCC3086.rc \
    qccdadevd \
    key_file \
    nvscmd \
    coredump \
    libpttransport \
    libpttoolcmd \
    libhydprotocols \
    libengineframework \
    libcuratorlibrary \
    flash_image.xuv \
    version_info.txt

ENABLE_RVC := true
PRODUCT_PROPERTY_OVERRIDES += persist.vendor.qccdadevd_restart=false

# Disable unsupported feature
PRODUCT_COPY_FILES += \
    device/qcom/bengal_auto/permissions/auto_excluded_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/auto_excluded_hardware.xml \
