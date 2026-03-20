# V1 / V2 速查

只记录高置信度、在当前离线文档里能找到依据的常见迁移方向。遇到具体语法和限制，回看官方文档入口。

| 场景 | V1 常见写法 | V2 优先写法 | 备注 |
| --- | --- | --- | --- |
| 自定义组件定义 | `@Component` | `@ComponentV2` | 新组件默认 V2 |
| 可观察类 | `@Observed` | `@ObservedV2` + `@Trace` | V2 中字段变化依赖 `@Trace` |
| 组件内部局部状态 | `@State` | `@Local` | 常见的局部可变状态迁移方向 |
| 状态变化监听 | `@Watch` | `@Monitor` | 监听接口和回调信息不同 |
| 应用级内存状态 | `AppStorage` | `AppStorageV2` | 具体接口差异回官方文档 |
| 应用级持久状态 | 旧持久化状态方案 | `PersistenceV2` | 注意 `@Trace` 与手动 `save` 的边界 |
| V1 数据进入 V2 组件 | 直接透传常常不可靠 | `UIUtils.enableV2Compatibility` | 只作为混用过渡手段 |
| 普通对象转可观察 | 普通对象 + 手动兜底 | `UIUtils.makeObserved` | 用于 V2 组件里的可观察对象 |
| 普通对象先转 V1 观察对象 | 无 | `UIUtils.makeV1Observed` | 主要用于 V1/V2 过渡桥接 |

## 注意

- 这不是完整映射表。
- `@Prop`、`@Link`、`@Provide`、`@Consume` 等场景不要凭经验硬映射，先回官方文档确认。
- 只要需要写真实代码，就去看 `official-doc-entrypoints.md`。
