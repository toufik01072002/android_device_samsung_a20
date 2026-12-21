# 7Ktel Android SIM-state companion for the Samsung Galaxy A20 (a20).
#
# Include this fragment from the FULL Android ROM product makefile:
#   $(call inherit-product, device/samsung/a20/7ktel_radio_bridge.mk)
#
# Deliberately not included by the recovery-only device.mk in this repository.

PRODUCT_PACKAGES += 7KtelRadioBridge

PRODUCT_COPY_FILES += \
    device/samsung/a20/7ktel-radio-bridge/default-permissions-7ktel.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/default-permissions/7ktel-radio-bridge.xml
