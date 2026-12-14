# AI Coding Skills

[English](./README.md) | 简体中文

适用于 AI 编程助手的可复用 skills 集合。

## Skills

### init-opensource

**一键安装：**
```bash
npx skills add https://github.com/inscripoem/skills --skill init-opensource
```

**功能简介：**
将个人项目自动转换为可发布的开源仓库，一键生成所有必要文件：

- 初始化 Git 仓库 + `.gitignore`（自动检测技术栈）
- 生成 `LICENSE`（9 种可选，默认推荐 MIT）
- 生成 `CODE_OF_CONDUCT.md`（贡献者公约 v2.1）
- 生成 `CONTRIBUTING.md`（含目录的完整贡献指南）
- 生成 GitHub Issue / PR 模板（Bug 报告、功能建议、配置、PR 模板）
- 生成 `README.md`（含徽章、安装说明、快速开始和交叉引用）
- 多语言支持（英文 + 中文 + 自定义语言），Issue/PR 模板语言可独立选择

用户可在开始时选择要执行的步骤和需要的语言，所有模板均来自权威开源项目。

### dense-cheatsheet

将笔记排成单面或双面 A4 速查表，每面三栏。

[![计数与概率速查表，左侧为正面，右侧为背面](docs/images/preview.webp)](skills/dense-cheatsheet/examples/preview.pdf)

**一键安装：**
```bash
npx skills add https://github.com/inscripoem/skills --skill dense-cheatsheet
```

**功能简介：**
助手将相关公式、对照表和例题编排在一起，再用可编辑的 Typst 源文件生成速查表。

- 根据题型选用判断图、步骤流程图和双向消息时序图，附[原生 Typst 绘图示例](skills/dense-cheatsheet/references/diagrams.md)
- 逐栏调整字号，若降至最小字号仍放不下，提示需要精简的栏位
- 导出打印用 PDF、逐面 PNG 预览图，以及每栏的字号和高度占用率
- 优先复用本机 Typst，需要时指导助手在 Windows、macOS 和 Linux 上安装

[![局部放大，展示计数公式选择和不放回抽球的概率分支](docs/images/detail.webp)](docs/images/detail.webp)

[完整 PDF](skills/dense-cheatsheet/examples/preview.pdf) · [示例源码](skills/dense-cheatsheet/assets/main.typ) · [排版模板](skills/dense-cheatsheet/assets/sheet.typ)

本模板使用 Typst 独立编写，多栏布局与表格设计参考了 Penny-Z 的 [CloudyPage 云中笺](https://github.com/Penny-Z/CloudyPage)。
