TARGET := iphone:clang:latest:12.0
ARCHS = arm64

include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = RoundTheCornersPrefs

RoundTheCornersPrefs_FILES = rtcRootListController.m
RoundTheCornersPrefs_FRAMEWORKS = UIKit
RoundTheCornersPrefs_INSTALL_PATH = /Library/PreferenceBundles
RoundTheCornersPrefs_CFLAGS = -fobjc-arc
RoundTheCornersPrefs_LDFLAGS = -undefined dynamic_lookup
RoundTheCornersPrefs_RESOURCE_DIRS = Resources

include $(THEOS_MAKE_PATH)/bundle.mk
