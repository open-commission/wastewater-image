ifeq ($(SYSDRV_PARAM), )
    SYSDRV_PARAM:=../../../Makefile.param
    include $(SYSDRV_PARAM)
endif

export LC_ALL=C
SHELL:=/bin/bash

CURRENT_DIR := $(shell pwd)
PKG_BIN := out

# 自动获取 SDK 交叉编译器的绝对路径，防止路径拼接错误
REAL_GCC   := $(shell which $(SYSDRV_CROSS)-gcc)
REAL_STRIP := $(shell which $(SYSDRV_CROSS)-strip)

PKG_CONF_OPTS += $(SYSDRV_CROSS_CFLAGS) -Os

ifeq ($(PKG_USE_THUMB2),YES)
PKG_CONF_OPTS += -mthumb -Wa,-mimplicit-it=thumb -mthumb-interwork
endif

all:
	rm -rf $(PKG_BIN);
	mkdir -p $(CURRENT_DIR)/$(PKG_BIN)/usr/bin;
	# 使用 REAL_GCC 确保调用的是 SDK 内部匹配 uclibc 的编译器
	$(REAL_GCC) $(PKG_CONF_OPTS) io.c -o $(PKG_BIN)/usr/bin/io
	$(REAL_STRIP) -s $(PKG_BIN)/usr/bin/io
	$(call MAROC_COPY_PKG_TO_SYSDRV_OUTPUT, $(SYSDRV_DIR_OUT_ROOTFS), $(CURRENT_DIR)/$(PKG_BIN))

clean: distclean

distclean:
	-rm -rf $(CURRENT_DIR)/$(PKG_BIN)