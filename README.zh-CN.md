[English](README.md) · [Türkçe](README.tr.md) · [Deutsch](README.de.md) · [العربية](README.ar.md) · [Kurmancî](README.ku.md) · [Español](README.es.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md)

# NextOpenSource

## 什么是 NextOpenSource

NextLife 独立的上游与开源适配工作区，服务于所有 HCC 项目。比较可复用软件、Core 仓库和自主开发，并记录来源、许可兼容性、维护、安全和适配边界。

公开的 Core 和文档工作区。不代表服务已运行、智能体已部署、权限已授予、结果已验证或规则已自动执行。

## 角色与工作标准

[NextDeveloper](https://github.com/human-centered-computing/nextdeveloper) 的 **开源专员** 角色以获授权的人员、AI 或混合工作方身份在此工作。人员问责、独立审查和人工批准仍然必需。

- 记录上游 URL、固定的提交或标签、准确许可证和声明、维护状态及依赖证据。
- 比较现有 Core、上游替代方案、扩展或适配器与自主开发，评估成本与对人的益处。
- 保留上游历史、署名和许可证；区分 Core 改动与本地化数据、呈现及产品原创价值。
- 记录补丁清单、更新策略、契约、许可和安全限制；向 NextSecurity 提交独立核验。

NextRoadmap 管理已批准的项目分析，NextOpenSource 管理详细上游评估和来源记录。[Core](Core/README.md) 是导入获授权上游源代码的共享位置，每个组件一个目录。独立维护的 Core 和产品仓库仍管理自己的适配代码；登记并链接它们，不创建竞合副本。分叉、发布、许可授予或集成不会自动获准。

## 项目工作区与工作流程

- 先阅读 [NextRoadmap](https://github.com/human-centered-computing/nextroadmap) 已批准的项目分析及适用的 HCC 政策，并使用 [工作记录模板](templates/WORKSPACE.md)。
- 记录范围、角色、负责人、准确的源文档修订版、证据、决策、限制、可衡量的验收标准和对人的益处、独立审查和所需的人工授权。通过可供审查的 PR 提交限定范围的变更。
- 不要在普通 Git 历史中保存秘密、个人数据或机密证据；有授权时可链接受控证据。不得自行批准、擅自扩大范围或在没有证据时声称已完成测试。

## Core 库

导入获授权后，[Core](Core/README.md) 保存可复用的第三方开源代码和来源记录。将上游基线与 HCC 适配、本地数据和产品呈现分开。首个登记组件 [NextID-Core](Core/NextID-Core/README.md) 是固定版本的 Keycloak 原始源码精确快照。

## 项目

- [NextData](NextData/README.md) — PostgreSQL、ClickHouse 和 Apache Parquet。

## 共同政策

[工程标准](https://github.com/human-centered-computing/.github/blob/main/ENGINEERING-STANDARDS.md) · [AI 治理](https://github.com/human-centered-computing/.github/blob/main/AI-GOVERNANCE.md) · [安全](https://github.com/human-centered-computing/.github/blob/main/SECURITY.md)

以英语为准。未来发布和许可需经过审查。本文不表示已发布或授予许可。
