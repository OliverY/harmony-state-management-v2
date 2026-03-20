# 官方文档入口

当需要具体 API 写法、版本限制、混用边界时，优先依赖已安装的 `harmony-next` skill；如果没找到，再回退到当前 skill 自带的本地精简参考。

## 解析依赖路径

优先运行：

```bash
bash scripts/resolve-harmony-next.sh
```

解析顺序：

1. `HARMONY_NEXT_SKILL_ROOT`
2. `CODEX_HOME/skills/harmony-next`
3. 常见用户级 skills 目录
4. 当前仓库内的 `harmony-next.skills-master/harmony-next`

如果返回 0，说明找到了 `harmony-next` 根目录。

## 找到 `harmony-next` 时

可以直接取目标文档路径：

```bash
bash scripts/resolve-harmony-next.sh skill
bash scripts/resolve-harmony-next.sh state-management
bash scripts/resolve-harmony-next.sh listeners
bash scripts/resolve-harmony-next.sh app-storage-v1
bash scripts/resolve-harmony-next.sh v1-decorators
```

## 优先文档

### 1. 状态管理总入口

- `state-management`

用途：

- 查 `AppStorageV2`
- 查 `PersistenceV2`
- 查 `UIUtils.makeObserved`
- 查 `UIUtils.enableV2Compatibility`
- 查 `UIUtils.makeV1Observed`
- 查 `@ComponentV2`、`@Local`、`@Param` 相关示例

### 2. V2 监听能力

- `listeners`

用途：

- 对照 `@Watch` 与 `@Monitor`
- 查 `IMonitor` / `IMonitorValue`

### 3. V1 应用级状态

- `app-storage-v1`

用途：

- 识别老代码中的 `AppStorage`、`link`、`prop`、`setAndLink` 等旧写法

### 4. V1 装饰器参数入口

- `v1-decorators`

用途：

- 快速识别 `@Provide` 等 V1 参数语义

## 检索建议

可以先用：

```bash
bash scripts/resolve-harmony-next.sh index
```

再在 `INDEX.md` 里搜路径。

## 找不到 `harmony-next` 时

回退到当前 skill 的**本地精简参考**：

1. `references/fallback/INDEX.md`
2. `references/fallback/state-management-v2-core.md`
3. `references/fallback/state-management-v2-listeners.md`
4. `references/fallback/state-management-v2-storage.md`
5. `references/fallback/state-management-v1-v2-bridge.md`

这些文档不是完整 API 手册，只覆盖状态管理 V2 的高频决策和常见写法。

示例：

```bash
bash scripts/resolve-harmony-next.sh index
```
