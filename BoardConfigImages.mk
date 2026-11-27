#
# SPDX-FileCopyrightText: 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
# Untouched A235FXXSEEZB1 vendor image, stored as verified xz parts.
#

A23_IMAGES_PATH := vendor/samsung/a23-images

BOARD_PREBUILT_VENDORIMAGE := $(A23_IMAGES_PATH)/images/vendor.img

# Kati caches $(wildcard), so test with the shell.
A23_VENDORIMAGE_PRESENT = $(shell test -f $(BOARD_PREBUILT_VENDORIMAGE) && echo true)
ifneq ($(A23_VENDORIMAGE_PRESENT),true)
$(shell python3 $(A23_IMAGES_PATH)/tools/assemble_images.py >&2)
ifneq ($(A23_VENDORIMAGE_PRESENT),true)
$(error a23-images: run python3 $(A23_IMAGES_PATH)/tools/assemble_images.py)
endif
endif
