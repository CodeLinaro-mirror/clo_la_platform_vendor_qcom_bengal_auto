# Kernel modules install path
KERNEL_MODULES_INSTALL := dlkm
KERNEL_MODULES_OUT := out/target/product/bengal_auto/$(KERNEL_MODULES_INSTALL)/lib/modules

include device/qcom/bengal_2w/BoardConfig.mk

override TARGET_BOARD_SUFFIX := _auto

TARGET_ARCH := arm64
TARGET_2ND_ARCH := arm
