export THEOS=/Users/ben/theos

ARCHS = arm64e
TARGET := iphone:clang:16.5:16.0
INSTALL_TARGET_PROCESSES = SpringBoard
THEOS_PACKAGE_SCHEME = rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = BaseTemplateTweak

BaseTemplateTweak_FILES = Tweak.xm
BaseTemplateTweak_CFLAGS = -fobjc-arc
BaseTemplateTweak_FRAMEWORKS = UIKit Foundation
BaseTemplateTweak_INSTALL_PATH = /Library/MobileSubstrate/DynamicLibraries

include $(THEOS_MAKE_PATH)/tweak.mk
include $(THEOS_MAKE_PATH)/aggregate.mk

internal-stage::
	mkdir -p $(THEOS_STAGING_DIR)/Library/MobileSubstrate/DynamicLibraries
	cp $(THEOS_OBJ_DIR)/BaseTemplateTweak.dylib $(THEOS_STAGING_DIR)/Library/MobileSubstrate/DynamicLibraries/
	cp BaseTemplateTweak.plist $(THEOS_STAGING_DIR)/Library/MobileSubstrate/DynamicLibraries/ 