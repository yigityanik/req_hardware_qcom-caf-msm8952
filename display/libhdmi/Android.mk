LOCAL_PATH := $(call my-dir)
include $(LOCAL_PATH)/../common.mk
include $(CLEAR_VARS)

LOCAL_C_INCLUDES += $(common_includes)
LOCAL_C_INCLUDES += $(TOP)/frameworks/native/opengl/include frameworks/native/opengl/include
LOCAL_C_INCLUDES += \
    frameworks/native/include \
    system/core/libutils/include \
    system/libbase/include \
    hardware/qcom-caf/msm8952/display/libhwcomposer \
    hardware/qcom-caf/msm8952/display/libgralloc \
    hardware/qcom-caf/msm8952/display/liboverlay

LOCAL_MODULE                  := libhdmi
LOCAL_VENDOR_MODULE           := true
LOCAL_MODULE_TAGS             := optional
LOCAL_SHARED_LIBRARIES        := $(common_libs) liboverlay libqdutils libbase
LOCAL_CFLAGS                  := $(common_flags) -DLOG_TAG=\"qdhdmi\" -Wno-float-conversion
LOCAL_HEADER_LIBRARIES        := display_headers generated_kernel_headers
LOCAL_SRC_FILES               := hdmi.cpp

include $(BUILD_SHARED_LIBRARY)