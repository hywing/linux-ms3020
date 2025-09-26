# MS3020 USB串口驱动 - ARM版本

## 介绍

MACROSILICON MS3020 USB转串口适配器驱动，支持ARM64架构交叉编译

## 编译环境

- **交叉编译工具链**: aarch64-poky-linux-gcc
- **内核源码路径**: /home/hywing/workspace/myir-imx-linux
- **目标内核版本**: 6.6.36-rt35

## 测试环境

- **交叉编译主机**: Ubuntu 22.04 LTS x86_64
- **ARM64目标**: MYIR MYD-LMX91开发板
- **内核版本**: 6.6.36-rt35

## 验证结果

- ✅ ARM64版本交叉编译成功
- ✅ 驱动在目标设备上加载正常
- ✅ 串口通信功能正常
- ✅ 自动加载功能正常
