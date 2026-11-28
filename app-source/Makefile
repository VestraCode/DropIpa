ARCHS = arm64
TARGET = iphone:clang:latest:12.0

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = DropIPA

DropIPA_FILES = main.m RootViewController.m
DropIPA_FRAMEWORKS = UIKit Foundation MobileCoreServices
DropIPA_CFLAGS = -fobjc-arc
DropIPA_INSTALL_PATH = /Applications

include $(THEOS_MAKE_PATH)/application.mk
