#
# OrangeFox product configuration for Nothing A001T (Galaxian).
#
# Device identifier
PRODUCT_DEVICE := Galaxian
PRODUCT_NAME := fox_Galaxian
PRODUCT_BRAND := Nothing
PRODUCT_MODEL := A001T
PRODUCT_MANUFACTURER := Nothing
PRODUCT_RELEASE_NAME := Nothing A001T (Galaxian)

# Device specific configs
$(call inherit-product, device/nothing/Galaxian/device.mk)

# Configure virtual_ab_ota/compression.mk
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/compression.mk)

# OrangeFox uses the TWRP common vendor tree (provided by the OFOX manifest)
$(call inherit-product, vendor/twrp/config/common.mk)

# Configure emulated_storage.mk
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# Configure base.mk
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Configure core_64_bit_only.mk
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)

# FUSE passthrough / vendor_boot recovery
PRODUCT_PROPERTY_OVERRIDES += \
    ro.twrp.vendor_boot=true \
    persist.sys.fuse.passthrough.enable=true
