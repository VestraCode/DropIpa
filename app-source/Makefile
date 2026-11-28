ARCHS = arm64
TARGET = iphone:clang:latest:12.0

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = DropIPA
DropIPA_FILES = main.m RootViewController.m
DropIPA_FRAMEWORKS = UIKit Foundation
DropIPA_CFLAGS = -fobjc-arc

# Указываем, куда ставить приложение (это важно для iOS 12)
DropIPA_INSTALL_PATH = /Applications

# Говорим системе, что у нас есть папка с ресурсами
include $(THEOS_MAKE_PATH)/application.mk
