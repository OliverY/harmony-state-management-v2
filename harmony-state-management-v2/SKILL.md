---
name: harmony-state-management-v2
description: Use when building or refactoring HarmonyOS ArkUI pages, custom components, or shared libraries and the task requires deciding on official state management V2, assessing V1-to-V2 migration cost, or handling temporary V1/V2 coexistence.
---

# 鸿蒙状态管理 V2

这个 skill 处理的是**鸿蒙官方状态管理 API V2**，不是团队内部自定义的“状态管理 V1/V2”概念。

## 什么时候用

- 新增 HarmonyOS 页面、组件、弹窗、卡片容器或基础库接口时
- 修改老页面、老自定义组件、老基础库，且涉及状态变量、状态传递、状态监听、全局状态或持久化状态时
- 需要判断“直接迁到 V2”还是“先不改造”时
- 需要在 V1/V2 混用阶段做过渡设计时

## 核心规则

1. 新页面、新组件、新基础库接口，默认使用状态管理 V2。
2. 老页面先评估迁移成本，再决定是否迁移。
3. 低成本：直接迁移到 V2。
4. 高成本：必须同时给出“暂不改造”和“全量改造”两套方案，并给出推荐理由。
5. 不允许在新增代码中继续扩散 V1 写法，混用只允许作为过渡手段。

## 默认 V2 能力

优先考虑这些鸿蒙官方状态管理 V2 能力：

- `@ComponentV2`
- `@ObservedV2`
- `@Trace`
- `@Local`
- `@Param`
- `@Monitor`
- `AppStorageV2`
- `PersistenceV2`

如果对象本身不可观察，但要在 V2 组件中驱动刷新，可优先检查 `UIUtils.makeObserved` 是否适用。

## 标准流程

### 1. 先判定任务类型

- 如果是新开发：直接走 V2，不讨论保留 V1。
- 如果是存量改造：继续做迁移评估。

### 2. 老页面先评估迁移成本

打开 `references/decision-matrix.md`，至少检查：

- V1 状态装饰器和监听写法的密度
- 自定义组件传值链是否深
- 是否依赖旧的全局状态/持久化状态方案
- 是否存在基础库耦合或共享组件耦合
- 是否需要 V1/V2 混用桥接
- 是否有测试或可回归验证手段

### 3. 输出决策

- 低成本：直接迁移到 V2，并说明改造范围、关键替换点和验证方式。
- 高成本：按 `references/migration-output-template.md` 输出两案：
  - 暂不改造
  - 全量改造

### 4. 混用阶段的约束

- 混用是过渡，不是最终态。
- 当 V1 状态需要在 `@ComponentV2` 中被观察时，优先检查 `UIUtils.enableV2Compatibility`。
- 当普通对象需要先变成可供 V1 观察的数据，再参与过渡桥接时，优先检查 `UIUtils.makeV1Observed`。
- 任何混用建议都要明确退出条件，避免长期共存。

## 输出要求

### 新开发输出

- 直接说明采用 V2。
- 指出将使用的核心能力，例如 `@ComponentV2`、`@ObservedV2`、`@Trace`、`@Local`、`AppStorageV2`、`PersistenceV2`。
- 如果要写代码，再回到官方文档确认具体语法和限制。

### 老页面输出

至少包含：

- 当前状态摘要
- 迁移成本结论
- 推荐路径
- 影响范围
- 验证方式

高成本场景必须显式给出两套方案，不能只说“以后再改”。

## 查官方文档的方式

这个 skill 不重复维护整套 API 细节。需要具体写法、限制、版本能力时：

1. 先运行 `bash scripts/resolve-harmony-next.sh`
2. 如果找到了 `harmony-next`，优先使用它的离线官方文档
3. 如果没找到，回退到 `references/fallback/INDEX.md` 开始读本地精简参考

优先查这些主题：

- `@ohos.arkui.StateManagement (状态管理)`
- `状态变量变化监听`
- `应用级变量的状态管理`
- `状态管理V1装饰器参数`

如果你的环境已经安装了 `harmony-next`，优先用环境变量 `HARMONY_NEXT_SKILL_ROOT` 指向它的根目录；没有设置时，再依赖 resolver 的常见目录自动发现。

如果 resolver 找不到 `harmony-next`，不要中断工作，改读本地精简参考。

- `references/fallback/state-management-v2-core.md`
- `references/fallback/state-management-v2-listeners.md`
- `references/fallback/state-management-v2-storage.md`
- `references/fallback/state-management-v1-v2-bridge.md`

## 约束

- 不要把“状态管理 V2”解释成团队私有规范。
- 不要编造 V1 和 V2 之间不存在的一一映射。
- 不要把 `UIUtils.enableV2Compatibility` 当成长期方案。
- 找到 `harmony-next` 时，优先以其离线文档为准。
- 只有在找不到 `harmony-next` 时，才依赖本地精简参考。
