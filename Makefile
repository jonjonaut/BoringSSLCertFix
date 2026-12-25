ARCHS = arm64 arm64e
INSTALL_TARGET_PROCESSES = SpringBoard
TARGET = iphone:clang:14.5:12.0

ifneq ($(_THEOS_PLATFORM),Darwin)
export PREFIX = $(THEOS)/toolchain/Xcode$(if $(THEOS_PACKAGE_SCHEME),11,16).xctoolchain/usr/bin/
endif

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = BoringSSLCertFix

BoringSSLCertFix_FILES = Tweak.c
BoringSSLCertFix_CFLAGS = -fobjc-arc
BoringSSLCertFix_LIBRARIES = substrate
BoringSSLCertFix_FRAMEWORKS = CoreFoundation Security
BoringSSLCertFix_USE_MODULES = 0

include $(THEOS)/makefiles/tweak.mk
