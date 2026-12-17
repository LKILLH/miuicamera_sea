# MiuiCamera patcheada sea/ocean - creditos: Yuri (LKILLH)
# Incluir no device.mk: $(call inherit-product-if-exists, $(DEVICE_PATH)/miuicamera/miuicamera.mk)
MIUICAMERA_PATH := $(DEVICE_PATH)/miuicamera
PRODUCT_PACKAGES += MiuiCamera
# OBRIGATORIO 108MP: bypass do arredondamento JPEG do cameraserver
PRODUCT_VENDOR_PROPERTIES += persist.vendor.camera.privapp.list=com.android.camera
PRODUCT_COPY_FILES += $(foreach f,$(wildcard $(MIUICAMERA_PATH)/lib/arm64/*.so),$(f):$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/MiuiCamera/lib/arm64/$(notdir $(f)))
PRODUCT_COPY_FILES += $(foreach f,$(wildcard $(MIUICAMERA_PATH)/lib64/*.so),$(f):$(TARGET_COPY_OUT_SYSTEM_EXT)/lib64/$(notdir $(f)))
PRODUCT_COPY_FILES += $(foreach f,$(wildcard $(MIUICAMERA_PATH)/etc/*.json),$(f):$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/$(notdir $(f)))
PRODUCT_COPY_FILES += $(foreach f,$(wildcard $(MIUICAMERA_PATH)/etc/permissions/*.xml),$(f):$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/$(notdir $(f)))
PRODUCT_COPY_FILES += $(foreach f,$(wildcard $(MIUICAMERA_PATH)/framework/*.jar),$(f):$(TARGET_COPY_OUT_SYSTEM_EXT)/framework/$(notdir $(f)))
PRODUCT_COPY_FILES += $(foreach f,$(wildcard $(MIUICAMERA_PATH)/device_features/*.xml),$(f):$(TARGET_COPY_OUT_PRODUCT)/etc/device_features/$(notdir $(f)))
