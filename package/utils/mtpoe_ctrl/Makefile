# SPDX-License-Identifier: GPL-2.0-only
#
# Copyright (C) 2018 adron@yapic.net

include $(TOPDIR)/rules.mk

PKG_NAME:=mtpoe_ctrl
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://github.com/adron-s/mtpoe_ctrl.git
PKG_SOURCE_DATE:=2026-03-04
PKG_SOURCE_VERSION:=af70c301fffc426cee456d8f03f3a172640d7ec1
PKG_SOURCE_SUBMODULES:=skip
PKG_MIRROR_HASH:=ac9e44881d9458513a60f48e5eeadfeb6502a864e8db975427bbf63aa6fb4cad

PKG_LICENSE:=GPL-2.0-only
PKG_LICENSE_FILES:=README
PKG_MAINTAINER:=Sergey Sergeev <adron@yapic.net>

include $(INCLUDE_DIR)/package.mk

define Package/mtpoe_ctrl
  SECTION:=utils
  CATEGORY:=Utilities
  DEPENDS:=+libuci +kmod-spi-dev
  TITLE:=MikroTik PoE controller utility
  URL:=https://github.com/adron-s/mtpoe_ctrl
endef

define Package/mtpoe_ctrl/description
  Query and configure MikroTik ATtiny PoE controllers over SPI.
endef

define Build/Compile
	$(TARGET_CC) $(TARGET_CPPFLAGS) $(TARGET_CFLAGS) \
		-DVERSION='"$(PKG_VERSION)"' -o $(PKG_BUILD_DIR)/mtpoe_ctrl \
		$(PKG_BUILD_DIR)/mtpoe_ctrl.c $(PKG_BUILD_DIR)/mk_com.c \
		$(TARGET_LDFLAGS) -luci
endef

define Package/mtpoe_ctrl/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/mtpoe_ctrl $(1)/usr/bin/
endef

$(eval $(call BuildPackage,mtpoe_ctrl))
