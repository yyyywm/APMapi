# ArduPilot API 文档开发规范

本文档定义了 ArduPilot API 文档系统的开发规范，供 AI Agent 在开发和维护文档时遵循。本规范补充项目现有的 [AGENTS.md](../arduplot/AGENTS.md) — 该文件关于代码贡献的规则同样适用于 AI 辅助的文档贡献。

---

## Table of Contents

- [1. 项目概述](#1-项目概述)
- [2. 目录结构](#2-目录结构)
- [3. 详细 API 页面规范](#3-详细-api-页面规范)
- [4. 概述页面规范](#4-概述页面规范)
- [5. Doxygen 配置](#5-doxygen-配置)
- [6. 样式规范](#6-样式规范)
- [7. 构建流程](#7-构建流程)
- [8. 常见问题修复](#8-常见问题修复)
- [9. 新增详细 API 页面检查清单](#9-新增详细-api-页面检查清单)

---

## 1. 项目概述

### 1.1 目的

为 ArduPilot 自动驾驶仪创建 Qt 风格的 API 参考文档，支持类/函数查询、继承关系查看、成员变量/函数签名等功能。

### 1.2 技术栈

| 技术 | 用途 |
|------|------|
| Doxygen | 从 C++ 头文件生成 XML |
| Sphinx | 静态文档生成器 |
| Breathe | Sphinx 与 Doxygen XML 的集成 |
| sphinxawesome-theme | 文档主题 |

### 1.3 快速开始

```bash
# 构建文档
cd /path/to/api-docs-sphinx
./build.sh

# 指定源码路径
./build.sh /path/to/ardupilot/libraries

# 本地预览
cd _build/html && python3 -m http.server 8080
```

---

## 2. 目录结构

```
api-docs-sphinx/
├── api/                      # 详细 API 参考页面
│   ├── ap_gps.rst
│   ├── ap_baro.rst
│   ├── ap_compass.rst
│   ├── ap_ahrs.rst
│   ├── ap_battmonitor.rst
│   ├── ap_rangefinder.rst
│   ├── ac_pid.rst
│   └── rc_channel.rst
│
├── sensors.rst               # 传感器概述
├── navigation.rst            # 导航系统
├── control.rst              # 控制系统
├── fixedwing.rst            # 固定翼
├── rover.rst                # Rover/车辆
├── power.rst                # 电源系统
├── safety.rst               # 安全系统
├── communication.rst        # 通信
├── can_dronecan.rst         # CAN/DroneCAN
├── mission.rst              # 任务/参数/电机
├── peripherals.rst          # 外设
├── utilities.rst            # 工具
├── developer.rst            # 开发者指南
│
├── index.rst                # 首页
├── conf.py                  # Sphinx 配置
├── Doxyfile.xml            # Doxygen 配置模板
├── build.sh                # 构建脚本
├── AI_DEVELOPMENT_GUIDE.md # 本文档
├── _static/
│   └── custom.css          # 自定义样式
└── output-xml/            # Doxygen XML 输出
```

---

## 3. 详细 API 页面规范

### 3.1 页面结构

每个详细 API 页面（`api/*.rst`）必须包含以下 8 个标准章节：

```rst
类名 Detailed Reference
=======================

.. contents::
   :local:
   :depth: 2

Header
------

**File:** ``libraries/XXX/XXX.h``

.. code-block:: cpp

   #include <XXX.h>

Class Documentation
-------------------

.. doxygenclass:: XXX
   :project: ArduPilot
   :members:
   :protected-members:
   :private-members:

Detailed Description
-------------------

[类的详细功能描述]

Inheritance
~~~~~~~~~~

[继承关系说明]

.. _xxx_public_types:

Public Types
-----------

[公共类型定义]

.. _xxx_public_members:

Public Member Variables
----------------------

[公共成员变量]

.. _xxx_public_functions:

Public Member Functions
---------------------

[按功能分组的公共成员函数]

Usage Example
------------

.. code-block:: cpp

   // 完整可运行的代码示例

See Also
--------

- :doc:`../sensors` - 概述页面链接
- **XXX** - 相关类说明
```

### 3.2 章节层级

使用 RST 标题层级（`=`、`-`、`~`、`^`）：

```rst
==================  # H1: 页面标题
Header              # H2: 主要章节
-------             # H2: 主要章节
Section             # H3: 子章节
~~~~~~~~
Subsection         # H4: 子子章节
^^^^^^^
```

### 3.3 See Also 规范

**必须包含**的链接：

```rst
See Also
--------

- :doc:`../sensors` - 概述页面
- **AP_GPS_UBLOX** - u-blox driver (see libraries/AP_GPS/)
```

**禁止**出现：

- 指向当前页面的链接（如 `This page`）
- 无法解析的 `:doxygen:` 链接

---

## 4. 概述页面规范

### 4.1 模块概述页面

每个模块页面（如 `sensors.rst`）的格式：

```rst
模块名称
========

.. contents::
   :local:
   :depth: 2

[模块描述]

类名 (简要描述)
--------------

**Header:** ``libraries/XXX/XXX.h``

**Inheritance:** [继承关系]

**Description:**
[1-2 句功能描述]

**Detailed Documentation:**

:doc:`api/xxx` - Detailed XXX API Reference

**Related Classes (Derived):**

- 类1
- 类2

**Backend Class:**

- 后端基类

**Usage Example:**

.. code-block:: cpp

   // 简短示例
```

### 4.2 链接规范

概述页面中的详细文档链接：

```rst
:doc:`api/xxx` - Detailed XXX API Reference
```

---

## 5. Doxygen 配置

### 5.1 Doxyfile.xml 模板

使用 `%INPUT_PATH%` 占位符：

```xml
INPUT                  = %INPUT_PATH%/AP_GPS \
                         %INPUT_PATH%/AP_Baro \
                         %INPUT_PATH%/AP_Compass \
                         %INPUT_PATH%/AP_AHRS \
                         %INPUT_PATH%/AP_BattMonitor \
                         %INPUT_PATH%/AP_RangeFinder \
                         %INPUT_PATH%/AC_PID \
                         %INPUT_PATH%/RC_Channel
```

### 5.2 添加新类

在 `Doxyfile.xml` 的 `INPUT` 部分添加：

```xml
%INPUT_PATH%/新类目录 \
```

### 5.3 关键配置说明

| 配置 | 值 | 说明 |
|------|-----|------|
| CLASS_GRAPH | YES | 生成类继承图 |
| HAVE_DOT | YES | 使用 GraphViz 增强图表 |
| CALL_GRAPH | YES | 函数调用图 |
| CALLER_GRAPH | YES | 函数调用者图 |
| INLINE_INHERITED_MEMB | YES | 内联显示继承成员 |
| EXTRACT_ALL | YES | 提取所有文档 |
| EXTRACT_PRIVATE | YES | 提取私有成员 |
| GENERATE_TREEVIEW | YES | 树形导航 |
| SEARCHENGINE | YES | 搜索引擎 |

---

## 6. 样式规范

### 6.1 CSS 文件

位置：`_static/custom.css`

### 6.2 代码框样式

**正确**（单层）：

```css
/* 移除外层容器样式 */
div[class^="highlight"].notranslate {
    padding: 0;
    margin: 0;
    background-color: transparent;
}

/* 仅在内层 highlight 容器设置样式 */
div.highlight {
    padding: 1rem;
    border-radius: 6px;
    background-color: var(--pst-color-pre-bg, #f6f8fa);
}
```

**禁止**设置：
- 外层 `div[class^="highlight"]` 的 padding 或背景色（会导致双重嵌套）

### 6.3 暗色模式支持

使用 CSS 变量和 `html.dark` 选择器：

```css
html.dark div.highlight {
    background-color: #1e1e1e !important;
    color: #d4d4d4;
}
```

---

## 7. 构建流程

### 7.1 构建命令

```bash
cd /path/to/api-docs-sphinx
./build.sh
```

### 7.2 指定源码路径

```bash
./build.sh /path/to/ardupilot/libraries
```

### 7.3 本地预览

```bash
cd _build/html
python3 -m http.server 8080
```

### 7.4 部署到 GitHub Pages

推送到 master 分支后，GitHub Actions 自动构建部署。

---

## 8. 常见问题修复

### 8.1 代码框双重嵌套

**问题**：代码框有两层背景/边框

**原因**：同时设置了外层和内层容器的样式

**解决**：只保留 `div.highlight` 的样式，移除外层样式

### 8.2 See Also 链接错误

**问题**：`:doxygen:` 指令无法解析

**解决**：使用简单文本替代

```rst
- **AP_GPS_UBLOX** - u-blox driver (see libraries/AP_GPS/)
```

### 8.3 暗色模式不生效

**问题**：代码框在暗色模式下仍是白色

**解决**：确保使用 `html.dark` 选择器（sphinxawesome-theme 使用）

```css
html.dark div.highlight {
    background-color: #1e1e1e !important;
}
```

---

## 9. 新增详细 API 页面检查清单

添加新类的详细文档时，必须完成：

- [ ] 在 `api/` 目录创建 `xxx.rst` 文件
- [ ] 包含完整的 8 个标准章节
- [ ] 添加 `doxygenclass` 指令
- [ ] 编写详细的函数说明（包括参数、返回值）
- [ ] 添加可运行的代码示例
- [ ] 正确填写 See Also 链接
- [ ] 在概述页面添加链接
- [ ] 运行 `./build.sh` 验证
- [ ] 检查无 RST/Sphinx 警告

---

## 更新日志

- 2024-03: 初始版本
- 2024-xx: [记录后续更新]
