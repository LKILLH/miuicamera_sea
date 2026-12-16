# MiuiCamera (patcheada, sem LSPosed) - incluir no device.mk:
#   $(call inherit-product-if-exists, $(DEVICE_PATH)/miuicamera/miuicamera.mk)
# ou colar este bloco direto no device.mk antes do inherit do vendor.

MIUICAMERA_PATH := $(DEVICE_PATH)/miuicamera

PRODUCT_PACKAGES += MiuiCamera

# 15 libs JNI em priv-app/MiuiCamera/lib/arm64 (namespace system_ext enxerga libbinder)
PRODUCT_COPY_FILES += $(foreach f,$(wildcard $(MIUICAMERA_PATH)/lib/arm64/*.so),$(f):$(TARGET_COPY_OUT_SYSTEM_EXT)/priv-app/MiuiCamera/lib/arm64/$(notdir $(f)))

# Libs de apoio em system_ext/lib64 (inclui libmicam_shim.so patcheada)
PRODUCT_COPY_FILES += $(foreach f,$(wildcard $(MIUICAMERA_PATH)/lib64/*.so),$(f):$(TARGET_COPY_OUT_SYSTEM_EXT)/lib64/$(notdir $(f)))

# Configs cameraopt/cameracustomize/cameraopt_thirdParty/camerascene
PRODUCT_COPY_FILES += $(foreach f,$(wildcard $(MIUICAMERA_PATH)/etc/*.json),$(f):$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/$(notdir $(f)))

# Permissoes privilegiadas + bibliotecas compartilhadas
PRODUCT_COPY_FILES += $(foreach f,$(wildcard $(MIUICAMERA_PATH)/etc/permissions/*.xml),$(f):$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/$(notdir $(f)))

# Jars de framework (miui-cameraopt, companion)
PRODUCT_COPY_FILES += $(foreach f,$(wildcard $(MIUICAMERA_PATH)/framework/*.jar),$(f):$(TARGET_COPY_OUT_SYSTEM_EXT)/framework/$(notdir $(f)))

# device_features ocean/sea
PRODUCT_COPY_FILES += $(foreach f,$(wildcard $(MIUICAMERA_PATH)/device_features/*.xml),$(f):$(TARGET_COPY_OUT_PRODUCT)/etc/device_features/$(notdir $(f)))
