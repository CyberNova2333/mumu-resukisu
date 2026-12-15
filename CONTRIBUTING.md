# 贡献指南

先读[一次可回退安装的主流程](repo-docs/walkthroughs/one-real-run.md)，再用[代码地图](repo-docs/code-map.md)找到修改入口。当前仅覆盖目标描述中指纹完全匹配的 Android 15 x86_64 引擎；新增目标必须提供独立描述与证据，不能通过放宽原指纹获得“兼容”。

## 修改与验证

在 Python 3.11+ 环境执行 `python -m pip install -e .`，然后运行 `python -m unittest discover -s tests -v`。Windows 文件句柄和链接边界需要在 Windows 验证；原生编译与模型验证按[构建与操作](docs-site/docs/index.md)单独运行。记录实际退出状态及未覆盖区域，不把主机模型称作模拟器验收。

行为、参数或责任边界改变时，前台同步 `repo-docs/` 的相应页面，并在变更记录中写下实际提交锚点与验证。只修改文档样式或导航时运行独立文档站构建，禁止把其成功当作原生构建或设备启动成功。

## 提交与许可

使用正式分支，提交标题采用 `type(scope): 中文描述`。作者为实际人类贡献者，使用其 SSH 签名；使用 AI 助手时附实际执行助手的通用名作为 `Co-authored-by`，不写型号、版本或会话标记。不使用助手专用签名密钥。

提交前核对暂存区，只包含本次修改。镜像、APK、构建输出、日志、实例身份、本机路径和凭据留在忽略目录。各组件许可见[来源清单](THIRD_PARTY.md)；本项目软件代码采用 `GPL-2.0-only`，继承的内核补丁必须保留上游许可与版权。

报告疑似安全问题请先阅读[报告边界](SECURITY.md)。

## 贡献许可约定 / Contribution Licensing

向本项目提交拉取请求（PR）、补丁或其他贡献时，你须确认对所提交内容享有合法授权权利并同意按项目适用的软件许可证（第一方原创代码为 [GNU GPLv2-only](LICENSE)，即 `GPL-2.0-only`）提供。引入第三方组件或附带独立图标、美术、字体资产的，须按 [`ASSETS_LICENSES.md`](ASSETS_LICENSES.md) 如实登记来源、原始作者与有效许可原文；请勿向本仓库引入与 `GPL-2.0-only` 不兼容的第三方源码（如 GPLv3-only 或 Apache-2.0 代码）。既有上游或第三方组件保留其各自原有许可。

When submitting a pull request, patch, or other contribution to this project, you confirm that you hold the requisite rights to license your submission under the applicable project software license ([GNU GPLv2-only](LICENSE), i.e., `GPL-2.0-only`, for first-party code). Any third-party components or standalone artwork, fonts, or icons must be truthfully documented in [`ASSETS_LICENSES.md`](ASSETS_LICENSES.md); do not introduce third-party code incompatible with `GPL-2.0-only` (such as GPLv3-only or Apache-2.0 code). Pre-existing upstream or third-party components retain their respective original licenses.

## 文档独立授权 / Separate documentation license

对于拟纳入官方文档站的原创文档贡献，贡献者应确认拥有相应许可权限，并在保留原有许可的同时，明确另行授予 [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) 许可。请在 PR 的文档授权项或其他可核实记录中列明授权材料及范围；未取得明确授权的贡献不得被标为已授权或纳入该 CC BY-SA 文档发布范围。对第三方材料，应说明来源、原始许可及可公开发布的依据。该确认不构成版权转让，不自动覆盖程序代码、代码示例、第三方材料或独立资产。

For original documentation contributions intended for the official documentation site, contributors must hold the requisite rights and expressly grant a separate [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) license while retaining existing grants. Identify the materials and scope in the PR documentation-license confirmation or another verifiable record. Materials without such authorization must not be marked as authorized or included in the CC BY-SA publication scope. Identify third-party sources, licenses and publication rights. This is not a copyright assignment and does not extend to software code, code examples, third-party materials or standalone assets.

文档源码仅在本项目维护；统一文档仓库仅接收经核验的构建产物。发现文档问题，请向本项目提交修复，不直接修改中央站点生成文件。

Maintain documentation at its source in this project; the central documentation repository receives verified build artifacts only. Submit corrections here, not as edits to generated central pages.
