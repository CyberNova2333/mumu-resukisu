# 工作约定

本项目提取已有模拟器适配成果；首次目标仅为已核验的 Android 15 x86_64 引擎。Android 12 与其他版本必须有独立目标描述和验收，禁止通过修改期望哈希冒充兼容。

- 保留原实验目录及证据，只迁入可维护源码、补丁、脱敏目标描述与测试。
- 不入库镜像、APK、构建产物、运行日志、实例标识、本机路径、凭据或私有服务信息。配置样例使用占位符；实际配置、输入、备份和报告位于忽略目录。
- 设备写入必须经过明确实例绑定、停机、镜像身份与哈希校验、独占句柄和回退事务。仅操作用户指定的独立测试实例；不写共享基础盘，不热卸载驱动，不更改全局安全策略。
- 不使用 Computer Use，不启动浏览器，不将此次重构当作新的设备测试授权。
- 保留上游版权与许可；第三方文件逐项登记来源。不要把既往实验成功写成重构代码已实机验收。
- 提交使用正式分支、Conventional Commits、人类作者、SSH 签名及 `Co-authored-by` 的实际 Agent 通用名；禁止模型档位、版本、会话标记及 Agent 专用签名密钥。未经明确授权不创建远端或推送。
- 验证入口由 README 与实际 package 定义确定；最终核对工作树和每项测试真实退出状态。

## 验证与文档站

主机测试使用 `python -m unittest discover -s tests -v`。文档链接测试使用 `pnpm --dir docs-site test`，文档构建使用 `pnpm --dir docs-site run docs:build`；先核对当前脚本定义，再按改动选择验证。文档站采用 VitePress 默认主题，从 `repo-docs/` 引用正文，产物与原生构建分离。文档通过不能记作设备验收。

## Repo docs

`repo-docs/` is the living guide; start with [the reading path](repo-docs/README.md) and [the main walkthrough](repo-docs/walkthroughs/one-real-run.md).
This repo's `repo-docs/` guide is reader-facing Chinese documentation. When updating reader-facing guide pages, use `repo-docs-zh` when available; keep Chinese reader handles in the prose and preserve exact source identifiers for lookup.
Read current source, scripts and tests before treating the guide as implementation truth. Choose `none`, `answer-only`, `foreground patch`, or `background sync` according to the actual knowledge gap. Patch the smallest owning page before the final answer when a durable gap would mislead. Update the walkthrough for boundary changes and the code map for responsibility changes. Record meaningful guide changes and actual verification in `repo-docs/change-log.md` with `Synced through <sha>`. Historical device evidence does not validate a refactored implementation.

## 项目简介与主页元数据 (meta.json)

- **项目名称**：MuMu ReSukiSU · MuMu 模拟器 ReSukiSU Root 安装与回退脚本
- **项目简介**：针对特定版本 MuMu Android 15 x86_64 模拟器的 ReSukiSU Root 镜像组装与单实例安装脚本，写入前会核对原始镜像指纹并保留备份以便回退。
- **公开状态**：已公开 (public) · 分类：`system-infra` · 主语言：`Python`
- **元数据说明**：仓库根目录的 [`meta.json`](meta.json) 供个人主页（[`cybernova-homepage`](https://github.com/CyberNova2333/cybernova-homepage)）读取项目简介、功能说明、技术栈和常用命令。修改项目主要功能、技术栈或文档站链接时请同步更新 `meta.json`。

## 文档维护与发布边界 / Documentation publication boundary

- 本仓库文档源码为唯一维护源；统一文档站仅收集经批准的编译产物，不建立第二份 Markdown 源码。
- `docs-site/` 与 `repo-docs/` 中纳入官方文档站的原创文档表达同时适用 CC BY-SA 4.0，具体边界见 `ASSETS_LICENSES.md` 与 `CONTRIBUTING.md`；软件代码遵循 `GPL-2.0-only`。
- 修复文档必须回到本项目；不得手工修改中央生成页面或未经授权跨仓提交。发布与域名切换遵循本项目现有分支和部署门禁。
- 记录来源提交、构建及许可校验结果；未获公开批准的内容不得进入公开产物。文档构建不能代替业务验收。
