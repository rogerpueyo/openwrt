LEDS_MENU:=LED modules

define KernelPackage/leds-reset
  SUBMENU:=$(LEDS_MENU)
  TITLE:=reset controller LED support
  DEPENDS:= @TARGET_ath79
  KCONFIG:=CONFIG_LEDS_RESET=m
  FILES:=$(LINUX_DIR)/drivers/leds/leds-reset.ko
  AUTOLOAD:=$(call AutoLoad,60,leds-reset,1)
endef

define KernelPackage/leds-reset/description
 Kernel module for LEDs on reset lines
endef

$(eval $(call KernelPackage,leds-reset))

define KernelPackage/dsa-ar9331
  SUBMENU:=Network Devices
  TITLE:=Atheros AR9331 and QCA9533 integrated switch DSA support
  DEPENDS:=@TARGET_ath79 +kmod-dsa +kmod-regmap-core
  KCONFIG:=CONFIG_NET_DSA_AR9331 CONFIG_NET_DSA_TAG_AR9331
  FILES:=$(LINUX_DIR)/drivers/net/dsa/qca/ar9331.ko \
	$(LINUX_DIR)/net/dsa/tag_ar9331.ko
  AUTOLOAD:=$(call AutoLoad,42,tag_ar9331 ar9331,1)
endef

$(eval $(call KernelPackage,dsa-ar9331))
