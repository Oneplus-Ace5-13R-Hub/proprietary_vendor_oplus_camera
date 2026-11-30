LOCAL_PATH := vendor/oplus/camera/giulia

# Blob dependencies
PRODUCT_PACKAGES += \
    android.hardware.graphics.common-V3-ndk.vendor

# Framework
# PRODUCT_BOOT_JARS += \
#    oplus-framework

# Init
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/init/init.camera_process.rc:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/init/init.camera_process.rc

# Permissions
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/permissions/oplus_google_lens_config.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/oplus_google_lens_config.xml \
    $(LOCAL_PATH)/configs/permissions/privapp-permissions-oplus.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-oplus.xml \
    $(LOCAL_PATH)/configs/sysconfig/hiddenapi-package-oplus-whitelist.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/sysconfig/hiddenapi-package-oplus-whitelist.xml

# Properties
PRODUCT_PRODUCT_PROPERTIES += \
    persist.vendor.camera.privapp.list=com.oplus.camera \
    ro.com.google.lens.oem_camera_package=com.oplus.camera \
    ro.com.google.lens.oem_image_package=com.oneplus.gallery \
    ro.oplus.system.camera.name=com.oplus.camera \
    ro.camera.disableHeicUltraHDR=1 \
    oplus.software.camera.10bit=1 \
    vendor.camera.skip_unconfigure.packagelist=com.oplus.camera \
    ro.oplus.camera.facing.front.need.disable.nfc=1 \
    ro.oplus.camera.speechassist=true \
    ro.build.version.oplus.api=38 \
    ro.build.version.oplus.sub_api=48 \
    ro.build.version.oplus.module.sub_api=2 \
    ro.camera.privileged.3rdpartyApp=com.mediatek.expert.mtkcamhelper;com.aiunit.aon; \
    persist.logd.log.load.camerahalserver.lower_limit=1000 \
    persist.logd.log.load.camerahalserver.threshold=800000 \
    persist.logd.log.load.camerahalserver.upper_limit=3000 \
    persist.logd.log.load.com.oplus.camera.lower_limit=1000 \
    persist.logd.log.load.com.oplus.camera.threshold=800000 \
    persist.logd.log.load.com.oplus.camera.upper_limit=3000 \
    persist.logd.log.load.vendor.qti.camera.provider-service_64.lower_limit=500 \
    persist.logd.log.load.vendor.qti.camera.provider-service_64.threshold=400000 \
    persist.logd.log.load.vendor.qti.camera.provider-service_64.upper_limit=1500 \

# Deferred capture
# ro.oplus.* is labelled vendor_camera_prop, and /product/build.prop is loaded
# from the init domain, which is not allowed to set that property type. Keep
# these in /vendor so they are applied from the vendor_init context. With these
# enabled the quick JPEG is promoted to MediaStore right after capture, so the
# photo shows up in the gallery immediately instead of waiting for the deferred
# processing job to finish.
PRODUCT_VENDOR_PROPERTIES += \
    ro.oplus.camera.defercap.support=1 \
    ro.oplus.camera.defercap.all.quick.visible.support=1

# Camera
$(call soong_config_set,camera,target_ships_oplus_cam,true)
$(call soong_config_set,camera,allow_nonincreasing_timestamps,true)
$(call soong_config_set,libgui,num_buffer_slots,96)

# OPlus FWK
$(call inherit-product, hardware/oplus/oplus-fwk/oplus-fwk.mk)

# Photo
$(call soong_config_set,camera,package_name,com.oplus.packageName)

# Video
$(call soong_config_set_bool,camera,override_format_from_reserved,true)

# Inherit from camera-vendor.mk
$(call inherit-product, vendor/oplus/camera/giulia/blobs/blobs-vendor.mk)

# Common SEpolicy
include vendor/oplus/camera/sepolicy/SEPolicy.mk
