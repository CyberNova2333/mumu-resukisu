<!-- mumu-resukisu · 请保留适用项并填写真实证据；不适用标记 N/A 并说明理由。 / Keep applicable items; explain N/A and unrun checks. -->

## 变更说明 / Summary

<!-- 为什么改、改了什么、关联 Issue；不要在公开 PR 中披露敏感漏洞或凭据。 -->

## 影响范围 / Impact

<!-- 受影响模块、兼容性、配置/数据/接口迁移、回滚方式；无影响请说明。 -->

## 验证 / Verification

| 检查或命令 / Check or command | 结果 / Result | 证据、环境或未运行原因 / Evidence or limitation |
| --- | --- | --- |
| | | |

## 项目专项检查 / Project-specific checks

- [ ] 目标适配：注明精确引擎/Android 版本、目标描述与镜像身份，不以放宽哈希匹配伪称兼容。
- [ ] 设备事务：核对实例绑定、停机、独占句柄、备份及可回退步骤；不得修改共享基础盘或全局安全策略。
- [ ] 上游 ReSukiSU 等引入材料保留来源、版本、许可及签名/校验依据。
- [ ] 记录 `python -m unittest discover -s tests -v`；原生构建、仿真器实测和文档测试分开报告，实机写入须另获授权。

## 通用检查 / Common checklist

- [ ] 变更与文档、配置、测试及实际行为一致；已列明兼容性、风险和未验证项。
- [ ] 遵循本仓库现行提交、署名、签名与分支要求；未绕过测试或安全门禁。
- [ ] 未引入凭据、个人敏感数据、未经授权的第三方素材；新增第三方内容已记录来源及有效许可。

<!-- 提交贡献适用本仓库标准开源协议：软件代码为 GPL-2.0-only（LICENSE），docs-site/ 与 repo-docs/ 原创文档内容同时适用 CC BY-SA 4.0；如引入第三方组件或资产，请按 CONTRIBUTING.md 与 ASSETS_LICENSES.md 记录来源及原有效许可。 -->
