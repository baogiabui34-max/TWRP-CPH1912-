# Device-specific product configuration for OPPO A5s (CPH1912).
# WIP: validate inheritance paths against the selected TWRP branch.

# Common TWRP configuration is branch-dependent; add the correct
# inherit-product statement after pinning the recovery source branch.

PRODUCT_PROPERTY_OVERRIDES += \
    ro.product.device=CPH1912 \
    ro.product.model="OPPO A5s" \
    ro.product.brand=OPPO \
    ro.product.manufacturer=OPPO \
    ro.product.hw=18511
