---
title: Windows 原生 USB HID 硬件 PEQ 控制与 WPF 亚克力毛玻璃工具开发实战
date: 2026-12-13
tags:
  - C#
  - WPF
  - USB-HID
  - 桌面工具
  - 开源项目
---

## 1. 痛点与目标

使用基于 WalkPlay 方案的 USB-C 解码耳放 / 小尾巴（硬件支持 10 段片内 PEQ）时，每次切换调音预设都要打开浏览器、连接 WebHID、等待网页加载甚至登录账号，日常听歌 / 打游戏来回切换非常割裂。

目标很纯粹：做一个**零第三方依赖、开机静默驻留托盘、快捷键秒切、界面贴近 Windows 11 原生毛玻璃质感**的离线桌面小插件——也就是开源项目 **[TE-C-EQ-Switcher](https://github.com/RoeAcg/TE-C-EQ-Switcher)**。

---

## 2. 技术选型：为什么不用 Electron / Python 打包？

桌面端常驻小工具最忌讳「为了切两套 EQ 吃掉 300 MB 内存、打出一个 80 MB 的安装包」。参考之前在 [[实验室自动化测试上位机架构与技术文档工程化实践|上位机工程实践]] 中的轻量化思路，这次直接走极端精简路线：

- **纯 C# + WPF (.NET Framework 4.x)**：直接调用 Windows 自带的 `csc.exe` 命令行编译脚本（`build.bat`），无需安装 Visual Studio 或下载任何 NuGet 包。
- **单文件极小体积**：最终产物 `TE-C_EQ_Switcher.exe` 仅 **~73 KB**，冷启动毫秒级，零运行时分发负担。

---

## 3. 核心实现要点

### 3.1 Win32 USB HID 原生通信与无损 biquad 抓取
不依赖浏览器 WebHID，直接 P/Invoke 调用 Windows 原生 `setupapi.dll` 与 `hid.dll` 枚举指定 `VID/PID` 设备并读写 HID Report：
- **原样抓取，不二次拟合**：在官方网页调好一套 EQ 后，插件直接从芯片读出完整的 **10 段原始 biquad 系数与全局增益** 存入本地 `presets.json`，避开不同端浮点计算公式微小差异导致的听感偏移。
- **写入后自动回读校验**：切换预设写入芯片后立即执行回读比对，确认寄存器/RAM 真正生效，防止 USB 休眠或总线忙碌导致「界面显示切换成功、实际没写进去」的假象。
- **防重复抓取检测**：抓取前比对已有预设指纹，避免把同一套当前芯片参数误覆盖到多个槽位。

### 3.2 Win11 原生 DWM Acrylic 毛玻璃与高 DPI 适配
- 使用 WPF 负责矢量排版与动画，彻底解决传统 WinForms 在 125% / 150% / 200% 缩放下模糊和错位的问题；
- 调用 DWM API 启用 Windows 11 原生圆角阴影与 Acrylic 亚克力模糊效果，实现无边框可拖拽悬浮窗、位置持久化记忆与一键置顶停留。

### 3.3 日常无感交互设计
- **单实例互斥锁（Mutex）**：重复双击不拉起多个进程，直接唤醒已有窗口；
- **系统级全局热键**：注册 `RegisterHotKey`，支持后台静默秒切前两套常用预设及一键呼出/收起悬浮窗；
- **开机静默自启**：支持 `--tray` 启动参数，开机直接缩进托盘不弹窗打扰。

---

## 4. 项目与交付

- 源码与 Release 仓库：[RoeAcg/TE-C-EQ-Switcher](https://github.com/RoeAcg/TE-C-EQ-Switcher)
- 本地个人预设 `presets.json` 与编译产物 `*.exe` 通过 `.gitignore` 严格与源码隔离，二进制成品通过 GitHub Releases 附带 SHA256 校验值独立分发。
