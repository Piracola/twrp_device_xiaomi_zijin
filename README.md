# Xiaomi Civi 1S（zijin）· TWRP-Test

目标机型为 Xiaomi Civi 1S，代号 `zijin`，平台 SM7325。针对 HyperOS V816.0.12.0.ULPCNXM（Android 14）构建 [TWRP-Test 16](https://github.com/TWRP-Test/platform_manifest_twrp_aosp/tree/twrp-16.0) 恢复环境。保留原厂 5.4.274 内核和 vendor_boot，使用 v3 boot 中的恢复 ramdisk。

**开发中，尚未通过实机验证。** 设备没有独立的 recovery 分区。构建目标是 bootimage。现有 TWRP 3.7.0 的实测结果只作为对照。

设备配置参考 [chilan666 的 zijin 设备树](https://github.com/chilan666/android_device_xiaomi_zijin-twrp/tree/70ea2350b37db546c82798dc8fef1ca66ffb26d3)。私有构建输入与源码分开管理。仓库不包含用户数据、APatch 镜像或设备分区备份。
