# Inherit common mobile Lineage stuff
$(call inherit-product, vendor/lineage/config/common.mk)

# Include AOSP audio files
$(call inherit-product-if-exists, frameworks/base/data/sounds/AudioPackage14.mk)
include vendor/lineage/config/aosp_audio.mk

# Include Lineage audio files
include vendor/lineage/config/lineage_audio.mk
$(call inherit-product, vendor/lineage/audio/audio.mk)

# Default notification/alarm sounds
ifeq ($(WITH_GMS),true)
PRODUCT_PRODUCT_PROPERTIES += \
    ro.config.notification_sound?=Kernel.ogg \
    ro.config.alarm_alert?=Fresh_morning.ogg
else
PRODUCT_PRODUCT_PROPERTIES += \
    ro.config.notification_sound?=Argon.ogg \
    ro.config.alarm_alert?=Hassium.ogg
endif

# Apps
PRODUCT_PACKAGES += \
    AvatarPicker \
    LatinIME

ifeq ($(WITH_GMS),false)
PRODUCT_PACKAGES += \
    Backgrounds \
    Canvas \
    Glimpse
endif

# Charger
PRODUCT_PACKAGES += \
    product_charger_res_images \
    product_charger_res_images_vendor

# Credential storage
PRODUCT_PACKAGES += \
    android.software.credentials.prebuilt.xml

# Freeform window management
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.software.freeform_window_management.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/android.software.freeform_window_management.xml

# Legal
PRODUCT_PRODUCT_PROPERTIES += \
    ro.evolutionlegal.url=https://evolution-x.org/legal.php

# Media
PRODUCT_PRODUCT_PROPERTIES += \
    media.recorder.show_manufacturer_and_model=true

# SystemUI plugins
PRODUCT_PACKAGES += \
    QuickAccessWallet

# TextClassifier
PRODUCT_PACKAGES += \
    libtextclassifier_annotator_en_model \
    libtextclassifier_annotator_universal_model \
    libtextclassifier_actions_suggestions_universal_model \
    libtextclassifier_lang_id_model

PRODUCT_ARTIFACT_PATH_REQUIREMENT_ALLOWED_LIST += \
    system/etc/textclassifier/actions_suggestions.universal.model \
    system/etc/textclassifier/lang_id.model \
    system/etc/textclassifier/textclassifier.en.model \
    system/etc/textclassifier/textclassifier.universal.model

# TFLite service.
PRODUCT_PACKAGES += libtensorflowlite_jni

PRODUCT_ARTIFACT_PATH_REQUIREMENT_ALLOWED_LIST += \
    system/lib/libtensorflowlite_jni.so \
    system/lib64/libtensorflowlite_jni.so

# Themes
PRODUCT_PACKAGES += \
    ThemePicker \
    ThemesStub

# Wi-Fi Display
ifneq ($(TARGET_PROVIDES_WFD),true)
$(call inherit-product, hardware/lineage/wfd/wfd.mk)
endif
