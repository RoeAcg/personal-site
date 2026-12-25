---
title: Windows 桌面端给 AI Agent 接入 Word / Excel / WPS MCP 实战与防踩坑
date: 2026-11-28
description: 记录 Windows 桌面端为 AI Agent 接入 Word/Excel/WPS 本地 COM MCP 的配置实践、GBK 编码避坑与文档自动化闭环。
tags:
  - AI效率
  - 上位机与工具
  - 工程方法
aliases:
  - "03-学习记录/Windows桌面端给AI-Agent接入Office与WPS-MCP实战"
---

## 1. 为什么要做桌面端 Live MCP 接入

日常工程汇报、测试记录整理大量依赖 Word、Excel 和 WPS。如果用传统的 `python-docx` / `openpyxl` 脚本处理复杂文档，往往需要全量读取并另存重写，极易破坏原有版式、公式缓存和样式，还浪费大量上下文 Token。

通过 **Windows COM 自动化 + MCP（Model Context Protocol）**，可以直接让 AI Agent 接管本机已经打开的 Office / WPS 窗口，实现**原地局部读取、精准修改、随时 `Ctrl+Z` 撤回，且支持 Word 修订模式（Track Changes）留痕**。

---

## 2. 桌面端 MCP 选型与组件组合

在 Windows 桌面环境下，可以同时接入三套开源 Stdio MCP 服务覆盖主流办公软件：

| MCP 服务 | 对应开源项目 | 适用软件 | 核心优势 |
| :--- | :--- | :--- | :--- |
| **`word-live`** | `ykarapazar/word-mcp-live` | Microsoft Word | 原地局部编辑、表格样式、批注与修订模式留痕（可自定义修订作者名） |
| **`excel-live`** | `sbroenne/mcp-server-excel` | Microsoft Excel | 实时读取选区与公式计算结果、透视表、图表与条件格式 |
| **`wps-office`** | `lc2panda/wps-skills` | WPS 文字 / 表格 / 演示 | 配套 WPS JS 加载项与 PowerShell COM 桥接，打通国产办公套件 |

### 与离线文档生成套件（Skills）的分工
- **原地微调已有汇报/表格**：优先用上述 Live MCP，先读大纲或选区再局部写入，不破坏原文档结构；
- **从零批量生成或深度重构**：配合离线工具链（如 `python-docx` / `openpyxl` / `pptxgenjs` / `LibreOffice` 公式重算与校验脚本）批量生产并校验。

---

## 3. Windows 环境下最容易踩的两个编码与注册坑

1. **Windows 中文 GBK 控制台导致 MCP 静默掉线**
   - 部分基于 Python FastMCP 的服务在启动时会向标准输出/错误流打印含特殊字符的横幅，在 Windows 默认 GBK 编码下极易触发编码异常，导致客户端静默丢弃该 MCP 服务。
   - **解法**：在 MCP 启动环境变量中显式强制指定 `PYTHONUTF8="1"` 与 `PYTHONIOENCODING="utf-8"`，并适当放宽 `startup_timeout_sec`（如 60 秒）。
2. **WPS 加载项注册文件禁止带 UTF-8 BOM**
   - 注册 WPS JS 加载项的 `publish.xml` 必须保存为**无 BOM 的 UTF-8**，否则 WPS 启动时可能静默忽略插件加载。
3. **Word 修订模式区分 AI 修改痕迹**
   - 建议给 `word-live` 配置独立的修订作者环境变量（如 `MCP_AUTHOR=AI`），在审阅长报告时能一眼区分哪些段落是 AI 改的、哪些是自己改的。

---

## 4. 推荐使用工作流

1. 先用 Word / Excel / WPS 正常打开目标文档；
2. 明确指令让 Agent **先读大纲、当前选区或指定表格**，再执行局部替换或填数；
3. 重要文档先开修订模式，不满意直接 `Ctrl+Z` 撤回，确认无误再保存。

---

## 相关阅读

- [[实验室自动化测试上位机架构与技术文档工程化实践|实验室自动化测试上位机架构与技术文档工程化实践]]
- [[多设备AI编程Token消耗自建监控看板实战|多设备 AI 编程 Token 消耗自建监控看板实战]]
