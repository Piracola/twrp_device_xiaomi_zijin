# Xiaomi Civi 1S（zijin）· TWRP-Test 16

**开发版，仅供临时启动测试。禁止把本项目的 `zijin-test-boot-only.img` 直接刷入 boot。** 它带有 `twrpfastboot=1`，新版 [init](https://github.com/TWRP-Test/android_system_core/blob/eeedf3aa98da5d3fcd52fbe61764d5ad8b319c89/init/first_stage_init.cpp#L115-L120) 会优先进入恢复环境。常驻版必须单独构建和验证。

面向 SM7325 / K9E 的 HyperOS V816.0.12.0.ULPCNXM（Android 14）。[TWRP-Test](https://github.com/TWRP-Test/platform_manifest_twrp_aosp/tree/twrp-16.0) 提供 Android 16 恢复环境。系统继续使用原厂 5.4.274 内核、vendor_boot 和 DTBO。设备采用 A/B 布局，恢复环境在 v3 boot 的 ramdisk 中，没有独立 recovery 分区。

## 首次成功构建

[Actions #11](https://github.com/Piracola/twrp_device_xiaomi_zijin/actions/runs/52019801382) 使用设备树 [7e61bdf](https://github.com/Piracola/twrp_device_xiaomi_zijin/tree/7e61bdfac9f67c7abeb97506695b5b6a52be14b0) 和 [TWRP-Test recovery 06dee25](https://github.com/TWRP-Test/android_bootable_recovery/tree/06dee2564f56ed0ab319686dfd3302d8ed06276d)。输出为 192 MiB 的 `zijin-test-boot-only.img`。该次构建的 SHA-256 为 `1960175ac3099a55e388abd0ee9ea95c2ccc068dfc7398cd43825fed4864ca12`。其他构建请使用各自随附的 `SHA256SUMS`。

原厂内核比对、boot v3 头、AVB 内部摘要和高通组件直接依赖检查已通过。镜像无小米签名。打包时 `depmod` 提示缺少 `modules.order`、`modules.builtin` 和 `modules.builtin.modinfo`，恢复环境需要从设备加载厂商模块。尚未验证这版的实机启动、显示、触控和解密。

## GitHub Actions

所有编译、打包和镜像校验都在 [Build zijin recovery](https://github.com/Piracola/twrp_device_xiaomi_zijin/actions/workflows/build.yml) 运行。选择 `twrp-16.0` 分支，默认构建 `twrp_zijin` 的 `bootimage`。勾选 `inputs_only` 仅核对输入，无需下载 AOSP 源码，也不会生成镜像。

| 项目 | 检查内容 |
| --- | --- |
| 输入 | 内核和硬件文件摘要、设备代号、分区容量、FBE v2 配置、服务可执行文件与 XML |
| 编译 | 使用固定版本的 manifest，记录同步后各项目的提交和编译日志 |
| 镜像 | 对比原厂内核、v3 头、启动参数、版本信息、恢复环境与依赖文件 |
| 产物 | 成功时生成临时测试镜像和 SHA256SUMS，诊断日志单独保存 |

## 来源

- 原厂内核来自同版小米系统包，boot 的 SHA-256 为 `f255135df8442f144431320ec6600171649d18f42f03a50024cf59e462e173c2`。原厂 boot 头记录 Android 13 和 2025-01 安全补丁，系统分区是 Android 14。
- 设备配置参考 [chilan666 的 zijin 设备树](https://github.com/chilan666/android_device_xiaomi_zijin-twrp/tree/70ea2350b37db546c82798dc8fef1ca66ffb26d3)。高通服务及部分配套库取自 [zijin TWRP 3.7.0](https://sourceforge.net/projects/recovery-for-xiaomi-devices/files/zijin/) 的 ramdisk，原文件 SHA-256 为 `754d0c76f81055cabdf7bac31d3bf88fcee199e511c48334b6d424c7d371e866`。
- [私有依赖包](https://github.com/Piracola/twrp_device_xiaomi_zijin/releases/tag/inputs-zijin-v1) 只供构建，文件清单见 [inputs.sha256](inputs.sha256)。补充库按 [listeners.sha256](listeners.sha256) 从固定的上游提交获取。各文件沿用原有许可。仓库不收录用户分区备份或 APatch 镜像。

## 实机验收范围

已验证的原厂内核与老版 TWRP 3.7.0 组合可以进入恢复环境，使用触控，解密主用户存储并访问 APatch 模块目录。这些结果不能代替新版测试。

新版先核对显示、触控和 ADB，再验证元数据挂载、用户自行输入锁屏凭据后的内部存储读取、MTP、Fastbootd 和正常重启。编译通过不代表实机兼容。保留旧版可用镜像和原厂镜像，不在自动化流程中操作手机。
