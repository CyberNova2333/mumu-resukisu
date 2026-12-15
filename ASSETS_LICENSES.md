# MuMu ReSukiSU 人员署名、AI 工具、代码与资产许可清单

**标准文件名：** `ASSETS_LICENSES.md`<br>
**项目名称：** `MuMu ReSukiSU`<br>
**开发与维护主体：** `CyberNova`<br>
**上游仓库地址：** `https://github.com/CyberNova2333/mumu-resukisu`<br>
**记录覆盖范围：** 已核实本仓库全部受 Git 跟踪源码，包括 Python CLI/脚本（`src/`、`scripts/`）、独立用户态 C 辅助工具（`native/{loader,prestage,probes,common,tools/frida}/`）、`native/driver/` 内核补丁、`native/images/system-edit.c` 独立镜像编辑器（以上第一方及内核衍生代码均采用 `GPL-2.0-only`）、`THIRD_PARTY.md`、`licenses/{GPL-2.0,GPL-3.0}.txt` 与 `docs-site/` 自托管字体、脚本及文档授权。用户自行提供的 MuMu 虚拟磁盘/内核原镜像、上游 ReSukiSU/ACK 完整源码树、musl/Clang/e2fsprogs/Unicorn/Frida 等外部构建与测试工具不在本仓库分发。<br>
**项目主软件许可证：** [GNU GPLv2-only (`GPL-2.0-only`)](./LICENSE)（历史已发布版本曾按当时的 `AGPL-3.0-only` 及其附加条款公开分发，本次调整不溯及撤销既有版本已授予的有效许可）

1. 本清单如实记录项目贡献者、辅助工具、上游依赖及静态资产的来源与有效许可，不扩大或缩减任何上游有效许可证授予的权利，也不向第三方材料追加额外限制。
2. 仓库内既有的 `LICENSE`、`THIRD_PARTY.md`、`licenses/` 及字体/第三方原文继续原样保留并在此索引。

## 一、项目维护者与主要作者 (Project Maintainers & Authors)

| 记录编号 | 姓名或组织名称及角色 | Git 或平台账户关联 | 贡献与适用许可证范围 | 事实依据 |
| --- | --- | --- | --- | --- |
| `P-01` | CyberNova（项目维护者、原作者、版权持有人；Git 角色：Committer, Author） | `https://github.com/CyberNova2333` / `295488275+CyberNova2333@users.noreply.github.com` | 本仓库 Python 工具（`src/`、`scripts/`）、用户态 C 辅助程序（`native/{loader,prestage,probes,common,tools/frida}/`）、`native/images/system-edit.c`（调用 `libext2fs`）、`native/driver/` 内核增量适配补丁及测试采用 **`GPL-2.0-only`**（见 `LICENSE` 与 `THIRD_PARTY.md`）；`docs-site/` 与 `repo-docs/` 纳入官方文档站的原创文档内容同时另行适用非排他性 **`CC BY-SA 4.0`** | 本仓库 Git 提交历史及 `meta.json` |

## 二、AI 编程辅助工具 (AI Assistants)

本分区记录工程中实际使用的 AI 辅助工具；AI 工具与技术账户不作为独立的版权或开源许可主体。

| 工具记录编号及名称 | 技术账户或环境标识 | 使用上下文与协助范围 | 关联维护者 |
| --- | --- | --- | --- |
| `T-01`；Codex | `noreply@openai.com` | 在人类维护者指令、审阅与提交操作下参与代码草拟、重构、文档整理、测试编写与代码审查辅助（Git `Co-authored-by`） | `P-01` CyberNova |
| `T-02`；gemini-code-assist | `200291788+gemini-code-assist@users.noreply.github.com`（https://github.com/apps/gemini-code-assist） | 在人类维护者指令、审阅与提交操作下参与代码草拟、重构、文档整理、测试编写与审查辅助（Git `Co-authored-by`） | `P-01` CyberNova |
| `T-03`；DeepSeek | `noreply@deepseek.com` | 在人类维护者指令与审阅下参与工程辅助（Git `Co-authored-by`） | `P-01` CyberNova |

## 三、上游基线、依赖与第三方代码组件 (Upstream Baselines, Dependencies & Third-Party Components)

### 3.1 代码组件与原始作者主清单

| 组件编号及名称 | 类型与实际引入方式 | 仓库位置、发行物位置或调用关系 | 上游来源 | 原始作者与署名出处 | 备注 |
| --- | --- | --- | --- | --- | --- |
| `C-01`；ReSukiSU 内核适配补丁基线 | 上游固定提交补丁上下文（不入库完整源码或二进制模块） | `native/driver/resukisu.patch`、`native/driver/build-metadata.patch` | https://github.com/ReSukiSU/ReSukiSU（提交 `5785bdb8091304322f597f67d50e0b79f9815cb2`） | ReSukiSU Contributors | 已核实其 `kernel/LICENSE` 为 `GPL-2.0-only`、项目根 `LICENSE` 为 `GPL-3.0`；本仓仅存内核补丁增量，不引入 GPLv3 代码 |
| `C-02`；Android Common Kernel (ACK) 头文件增量补丁 | 内核头文件必要增量补丁（不入库完整 ACK 源码） | `native/driver/ack-task-layout.patch`、`native/driver/prepare-config.patch` | https://android.googlesource.com/kernel/common（提交 `c034535679d056565875fec24925fd21309040c5`） | The Linux Kernel Organization & Google AOSP Contributors | 保留原头文件 SPDX 与 `GPL-2.0-only` 许可 |
| `C-03`；e2fsprogs / libext2fs（外部构建依赖） | 宿主系统安装库（不捆绑源码或库文件） | 由 `native/images/system-edit.c`（`GPL-2.0-only`）单独链接构建 | https://github.com/tytso/e2fsprogs | Theodore Ts'o & e2fsprogs Contributors | `system-edit.c` 采用 `GPL-2.0-only` 并与其余工具链兼容 |
| `C-04`；Anime.js 4.5.0 | 第三方内嵌脚本（静态复制） | `docs-site/.vitepress/theme/vendor/animejs/` | https://github.com/juliangarnier/anime（v4.5.0） | Julian Garnier（`Copyright (c) 2025 Julian Garnier`） | 随附完整 MIT 原文；仅作为文档站独立前端动效库分发 |

### 3.2 原始许可、本地修改与组合边界

| 组件编号 | 原始部分的有效许可证及完整文本位置 | 本地修改部分适用许可 | 构建、链接与声明保留方式 |
| --- | --- | --- | --- |
| `C-01` | `GPL-2.0-only`（内核侧；全文见 `licenses/GPL-2.0.txt`）；外部配套管理器参考索引 `GPL-3.0-only`（`licenses/GPL-3.0.txt`） | 本项目内核适配增量按 `GPL-2.0-only` 提供，保留原上下文与版权 | 与上游内核源码树在用户构建期结合，遵循 `GPL-2.0-only`；严禁并入 GPLv3 源码 |
| `C-02` | `GPL-2.0-only`（`licenses/GPL-2.0.txt`） | 仅存最小内核结构布局与配置增量补丁（`GPL-2.0-only`） | 内核模块构建使用，与项目软件同属 `GPL-2.0-only` |
| `C-03` | `GPL-2.0-only` / `LGPL-2.0-or-later`（以所用发行版与上游 `NOTICE` 为准） | 无上游源码修改；调用方 `system-edit.c` 遵循 `GPL-2.0-only` | 独立本地主机工具二进制，遵循 `GPL-2.0-only` |
| `C-04` | `MIT`（`docs-site/.vitepress/theme/vendor/animejs/LICENSE.md`） | 无本地源码修改（原样静态内嵌） | 作为独立前端／文档站动效库静态分发，与主软件代码分离，完整保留 `LICENSE.md` |

## 四、独立美术、字体与项目标识资产 (Independent Artwork, Fonts & Project Identifier Assets)

本分区登记独立字体及其他静态资产（均不并入软件 `GPL-2.0-only` 许可）。

| 资产编号与名称 | 仓库路径与来源 | 作者 / 版权持有人与版权说明 | 适用许可证与完整文本位置 | 说明与专门条件 |
| --- | --- | --- | --- | --- |
| `A-01`；IBM Plex Sans | `docs-site/.vitepress/theme/fonts/ibm-plex-sans-latin-*.woff2`；IBM Plex Sans | `Copyright 2019 IBM Corp. All rights reserved.` | SIL Open Font License 1.1（`docs-site/.vitepress/theme/fonts/IBM-Plex-Sans-LICENSE.txt`） | 无 RFN；随 `docs-site` 构建静态分发，未修改字形，可自由替换，不得单独售卖字体文件本身 |
| `A-02`；JetBrains Mono | `docs-site/.vitepress/theme/fonts/jetbrains-mono-latin-500-normal.woff2`；JetBrains Mono | `Copyright 2020 The JetBrains Mono Project Authors` | SIL Open Font License 1.1（`docs-site/.vitepress/theme/fonts/LICENSE-jetbrains-mono.txt`） | 无 RFN；随 `docs-site` 构建静态分发，未修改字形，可自由替换，不得单独售卖字体文件本身 |

- 本仓库不含独立图形 Logo；项目名称 `MuMu ReSukiSU` 中提及 `MuMu` 与 `ReSukiSU` 仅用于真实说明适配目标，与网易 MuMu 及 ReSukiSU 上游均无官方隶属或背书关系。

### 文档独立许可记录 / Documentation licensing record

- **材料与边界 / Materials and scope**：`docs-site/` 与 `repo-docs/` 中纳入官方文档站的原创文档表达（含编译后的等同表达）适用非排他性 [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)，同时保留既有有效许可。软件代码及代码示例、构建脚本、配置、主题组件、第三方材料、字体及项目标识继续适用各自原许可证（软件部分 `GPL-2.0-only`，字体 `SIL OFL 1.1`，`Anime.js` `MIT`）。
- **发布边界 / Publication**：统一文档站计划发布于 https://docs.cbnv.me/mumu-resukisu/；文档源码在本项目维护，中央仓库仅聚合经核验的编译产物。
