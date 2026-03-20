# Harmony State Management V2 Skill

`harmony-state-management-v2` 是一个面向 AI 编程助手的 HarmonyOS 状态管理专家 skill，聚焦**鸿蒙官方状态管理 API V2** 的使用规范、迁移评估和 V1/V2 过渡策略。

> 感谢与推荐：本项目在鸿蒙离线文档导航与 skill 组织思路上，受益于 [linhay/harmony-next.skills](https://github.com/linhay/harmony-next.skills)。
> 如果你需要更完整的 HarmonyOS NEXT 离线参考，也推荐同时关注和使用这个项目。

它不是完整的 API 文档库。它的核心价值是：

- 新页面、新组件、新基础库接口默认走状态管理 V2
- 老页面先评估迁移成本，再决定是直接迁移还是给双方案
- 当环境中安装了 `harmony-next` 时，优先复用完整离线官方文档
- 当环境中没有 `harmony-next` 时，回退到 skill 自带的**本地精简参考**

[English Version](./README_en.md)

## 核心能力

- **V2 默认规则**：默认使用 `@ComponentV2`、`@ObservedV2`、`@Trace`、`@Local`、`AppStorageV2`、`PersistenceV2`
- **迁移评估**：通过 `decision-matrix.md` 判断低成本直迁还是高成本双方案
- **输出模板**：统一“直接迁移 / 暂不改造 / 全量改造”的回答结构
- **依赖发现**：通过 `scripts/resolve-harmony-next.sh` 发现外部 `harmony-next`
- **降级可用**：缺少外部依赖时，使用 `references/fallback/` 中的本地精简参考

## 工作方式

### 优先级

1. 如果设置了 `HARMONY_NEXT_SKILL_ROOT`，优先使用它指向的 `harmony-next`
2. 否则扫描常见 skills 安装目录
3. 如果都找不到，则回退到本地精简参考

### 适用场景

- 新增 HarmonyOS 页面、组件、基础库接口
- 修改老页面、自定义组件、共享基础库
- 判断是否要从 V1 迁移到 V2
- 设计 V1/V2 混用过渡方案

## 仓库结构

```text
.
├── README.md
├── README_en.md
├── .github/workflows/release.yml
└── harmony-state-management-v2/
    ├── SKILL.md
    ├── references/
    │   ├── decision-matrix.md
    │   ├── migration-output-template.md
    │   ├── official-doc-entrypoints.md
    │   ├── v1-v2-quick-map.md
    │   └── fallback/
    └── scripts/
        └── resolve-harmony-next.sh
```

说明：

- 发布给用户的主要内容是 `harmony-state-management-v2/`
- `docs-dev/`、`tests/`、`memory/`、`MEMORY.md`、`screenshots/` 和本地参考 checkout 不进入 Git

## 快速开始

### Codex / 自定义 Agent

使用这两个入口：

1. [`harmony-state-management-v2/SKILL.md`](./harmony-state-management-v2/SKILL.md)
2. [`harmony-state-management-v2/references/official-doc-entrypoints.md`](./harmony-state-management-v2/references/official-doc-entrypoints.md)

### Claude Code

1. 下载或 clone 本仓库
2. 将 `harmony-state-management-v2/` 目录放到你的 skills 目录，或压缩后上传

### Gemini CLI

如果你的环境支持直接安装单目录 skill，可安装 `harmony-state-management-v2/` 目录内容。

## 外部依赖

### 可选依赖：`harmony-next`

如果你已经安装了 `harmony-next`，建议设置：

```bash
export HARMONY_NEXT_SKILL_ROOT="/path/to/harmony-next"
```

这样 `harmony-state-management-v2` 会优先复用完整的 HarmonyOS 离线官方文档。

### 无外部依赖时

skill 不会失效。它会自动回退到：

- `references/fallback/INDEX.md`
- `references/fallback/state-management-v2-core.md`
- `references/fallback/state-management-v2-listeners.md`
- `references/fallback/state-management-v2-storage.md`
- `references/fallback/state-management-v1-v2-bridge.md`

这些是**本地精简参考**，适合常见开发和迁移判断，但不是完整 API 手册。

## 发布

GitHub Actions 会把 `harmony-state-management-v2/` 打包成 `harmony-state-management-v2.skill` 并用于 nightly/tag release。
