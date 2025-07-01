# Include the base products AndroidBoard.mk
ifeq ($(KERNEL_DEFCONFIG),)
     ifeq ($(TARGET_BUILD_VARIANT),user)
          KERNEL_DEFCONFIG := vendor/bengal_auto-perf_defconfig
     else
          KERNEL_DEFCONFIG := vendor/bengal_auto_defconfig
     endif
endif
include device/qcom/bengal_2w/AndroidBoard.mk
