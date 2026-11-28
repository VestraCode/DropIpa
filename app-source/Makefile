ARCHS = armv7 arm64
TARGET = iphone:clang:latest:12.0

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = DropIPA

DropIPA_FILES = main.m RootViewController.m
DropIPA_FRAMEWORKS = UIKit Foundation
DropIPA_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/application.mk
