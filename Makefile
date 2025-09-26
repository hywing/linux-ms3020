obj-m += ms3020.o

# ARM交叉编译配置
KERNEL_DIR ?= /home/hywing/workspace/myir-imx-linux
PWD := $(shell pwd)

# 交叉编译工具链 (从环境变量获取)
CROSS_COMPILE ?= aarch64-poky-linux-
ARCH ?= arm64

# 设置交叉编译环境
export CROSS_COMPILE
export ARCH

all:
	$(MAKE) -C $(KERNEL_DIR) M=$(PWD) modules

clean:
	$(MAKE) -C $(KERNEL_DIR) M=$(PWD) clean

# ARM目标安装 (复制到当前目录)
install:
	@echo "Installing ARM module to current directory..."
	@cp ms3020.ko ./ms3020-arm.ko
	@echo "ARM module installed as: ms3020-arm.ko"

# 显示编译信息
info:
	@echo "=== ARM Cross Compilation Info ==="
	@echo "Kernel Directory: $(KERNEL_DIR)"
	@echo "Cross Compile: $(CROSS_COMPILE)"
	@echo "Architecture: $(ARCH)"
	@echo "Current Directory: $(PWD)"
	@echo "================================"

.PHONY: all clean install info 