# 状态管理 V2 存储

## `AppStorageV2`

适合：

- 应用内存级共享状态
- 多页面或多组件共享、但不需要落盘的数据

注意：

- 同一个 key 不要混不同类型
- 设计 key 时保持稳定、可读

## `PersistenceV2`

适合：

- 需要持久化保存的 UI 状态
- 启动后需要恢复的数据

注意：

- `@ObservedV2` 对象中，真正自动驱动持久化/刷新判断的核心仍然是 `@Trace`
- 非 `@Trace` 字段变化，不要默认认为会自动持久化
- 有疑问时要考虑手动保存路径

## 选择建议

- 页面临时态：`@Local`
- 应用共享内存态：`AppStorageV2`
- 应用共享持久态：`PersistenceV2`

## 识别旧代码

如果老代码里出现这些词，通常说明还在 V1 或旧存储体系：

- `AppStorage`
- `link`
- `prop`
- `setAndLink`
- `setAndProp`
