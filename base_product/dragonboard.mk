#
# Copyright 2015 The Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

$(call inherit-product, device/generic/brillo/brillo_base.mk)

PRODUCT_NAME := dragonboard
PRODUCT_BRAND := Brillo

PRODUCT_DEVICE := dragonboard

# Install DragonBoard-specific config file for weaved.
PRODUCT_COPY_FILES += \
  device/qcom/dragonboard/base_product/weaved.conf:system/etc/weaved/weaved.conf

# Install DragonBoard-specific audio policy, audio efects config and mixer path files.
PRODUCT_COPY_FILES += \
  device/qcom/dragonboard/base_product/audio_policy.conf:system/etc/audio_policy.conf \
  device/qcom/dragonboard/base_product/audio_effects.conf:system/etc/audio_effects.conf \
  device/qcom/dragonboard/base_product/mixer_paths_sbc.xml:system/etc/mixer_paths_sbc.xml

# Include the copy-boot_X-to-boot implementation of the boot_control HAL.
PRODUCT_PACKAGES += \
  bootctrl.default
