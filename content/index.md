---
title: 首页
description: Roe 的个人数字花园：MCU 芯片应用测试、USB-PD 协议验证、上位机工程化与桌面工具开发实践
---

你好，我是 **Roe**，一名嵌入式系统与芯片应用测试工程师。

这里是我用来长期沉淀 **MCU 测试方法论、USB-PD 协议验证、工程复盘以及桌面与云端折腾记录** 的公开数字花园。所有笔记以本地 Markdown 为唯一数据源，经严格脱敏整理后自动构建上线。

---

## 核心知识板块（4 大主线 · 22 篇）

- **[[01-MCU测试与验证/index|01 · MCU 测试与验证（14 篇）]]**
  - [[01-MCU测试与验证/01-电参特性与模电/index|电参特性与模电（6 篇）]]：GPIO 拉灌电流、ADC 参考电压、BOD 欠压迟滞、HRC 时钟、OPA 差分 PGA 与半导体物理基础。
  - [[01-MCU测试与验证/02-上电时序与可靠性/index|上电时序与可靠性（3 篇）]]：冷上电启动时长与温压漂、OPA/LSE 冷启动脉冲、EEPROM/MTP 数据保持可靠性。
  - [[01-MCU测试与验证/03-架构验证与故障排查/index|架构验证与故障排查（5 篇）]]：通用 MCU 故障排查主手册、电源扰动跑飞、客诉软损伤与 Flash Diff、FPGA 硅前 DUT/VIP、LL 库双轨验证。
- **[[02-USB-PD与快充协议/index|02 · USB-PD 与快充协议（2 篇）]]**：USB PD Sink 全项验证/时序/保护/温漂补偿，以及 E-Marker BMC 眼图、裸抗浪涌与 UVLO 测试方法论。
- **[[03-上位机与工程方法/index|03 · 上位机与工程方法（3 篇）]]**：SCPI-VISA 上位机架构、MFC 高 DPI 与 WebView2 渐进式重构、技术文档门禁、项目执行复盘 Checklist 与 Office/WPS MCP。
- **[[04-桌面工具与运维折腾/index|04 · 桌面工具与运维折腾（3 篇）]]**：C#/WPF 原生 USB-HID 音频 EQ 与 Core Audio 工具、多设备 AI Token 零侵入监控看板、轻量云混合运维架构。

---

## 开源项目（GitHub）

- **[REDMI-Soundbar-2-Pro-EQ](https://github.com/RoeAcg/REDMI-Soundbar-2-Pro-EQ)**：REDMI 电脑音箱 2 Pro (OH31P) Win11 原生毛玻璃硬件控制台，零依赖单文件替代 Xiaomi C-HUB，解锁完整 10 段硬件 PEQ、3D 环绕、RGB 灯效与通道/提示音控制
- **[TE-C-EQ-Switcher](https://github.com/RoeAcg/TE-C-EQ-Switcher)**：Win11 原生毛玻璃悬浮插件，基于 C# WPF + USB HID 离线一键切换 WalkPlay 方案 USB-C 耳机 / 小尾巴 10 段硬件 PEQ 预设
- **[pyvisa-serial-autotest-template](https://github.com/RoeAcg/pyvisa-serial-autotest-template)**：带软限压/自动下电保护与 CRC16 帧状态机的 PyVISA + 串口自动化测试 Python 底座
- **[workspace-change-scanner](https://github.com/RoeAcg/workspace-change-scanner)**：零依赖 Python 工作区文档与代码增量变更扫描工具（周报/复盘助手）
- **[Video-Detection-System](https://github.com/RoeAcg/Video-Detection-System)**：基于深度学习与微服务架构的视频图像伪造检测平台
- **[personal-site](https://github.com/RoeAcg/personal-site)**：本站源码（Quartz v4 + GitHub Actions 自动部署）

---

> [!tip] 写作与发布原则
> - **先发出来，再慢慢改**：允许半成品笔记上线，随认知升级不断迭代。
> - **公私物理隔离**：本公开库仅存放脱敏后的通用方法论与个人学习沉淀，绝不放入未公开的公司数据、具体型号参数与私有源码。
