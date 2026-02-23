#!/bin/bash

#################################################
# 	Board Config (核心基础)
#################################################
export LF_ORIGIN_BOARD_CONFIG=BoardConfig-SD_CARD-Buildroot-RV1103_Luckfox_Pico-IPC.mk
export RK_CHIP=rv1106

# [极致裁剪 1] 彻底禁用原厂 IPC 应用框架，杜绝 OpenSSL 依赖和后台进程
export RK_APP_TYPE="None"

# [极致裁剪 2] 回收摄像头内存：将 CMA 从 24M 压缩到 1M。
# 这能为你的 Rust 程序多腾出约 23MB 的可用物理内存。
export RK_BOOTARGS_CMA_SIZE="1M"

export RK_KERNEL_DTS=rv1103g-luckfox-pico.dts

#################################################
#	BOOT_MEDIUM (存储与分区)
#################################################
export RK_BOOT_MEDIUM=sd_card
export RK_UBOOT_DEFCONFIG_FRAGMENT=rk-emmc.config

# [极致裁剪 3] 物理重构分区表：
# 1. 彻底删除巨大的 oem 和 userdata 分区（各省数百MB空间）。
# 2. 只有引导、内核和 rootfs。
# 3. "-" 代表 rootfs 自动占满 SD 卡剩余所有空间。
export RK_PARTITION_CMD_IN_ENV="32K(env),512K@32K(idblock),512K(uboot),32M(boot),160M(rootfs)"
# [极致裁剪 4] 禁用多余分区的挂载逻辑
export RK_PARTITION_FS_TYPE_CFG=rootfs@IGNORE@ext4

#################################################
#	TARGET_ROOTFS
#################################################
export LF_TARGET_ROOTFS=buildroot
export RK_BUILDROOT_DEFCONFIG=luckfox_pico_defconfig

#################################################
# 	Defconfig (交叉编译链)
#################################################
export RK_ARCH=arm
export RK_TOOLCHAIN_CROSS=arm-rockchip830-linux-uclibcgnueabihf
export RK_MISC=wipe_all-misc.img
export RK_UBOOT_DEFCONFIG=luckfox_rv1106_uboot_defconfig

# 注意：待会儿编译内核前，记得在 menuconfig 关掉 Multimedia Support
export RK_KERNEL_DEFCONFIG=luckfox_rv1106_linux_defconfig

# [极致裁剪 5] 彻底关掉摄像头 IQ 文件，省去几百个无用的 json 文件拷贝
export RK_CAMERA_SENSOR_IQFILES=""
export RK_CAMERA_SENSOR_CAC_BIN=""

# 禁用一切原厂测试
export RK_BUILD_APP_TO_OEM_PARTITION=n
export RK_ENABLE_ROCKCHIP_TEST=n

#################################################
# 	PRE and POST (脚本阻断)
#################################################

# [极致裁剪 6] 彻底注释掉预处理脚本，防止它们往镜像里塞东西
# export RK_PRE_BUILD_OEM_SCRIPT=luckfox-buildroot-oem-pre.sh
# export RK_PRE_BUILD_USERDATA_SCRIPT=luckfox-userdata-pre.sh

# 仅保留基础系统配置
export RK_POST_OVERLAY="overlay-luckfox-config overlay-luckfox-buildroot-init overlay-luckfox-buildroot-shadow"