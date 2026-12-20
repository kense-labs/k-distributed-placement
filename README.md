# k-distributed-placement

K0799 · 节点放置约束 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

反亲和与容量约束节点放置调度器，筛选满足需求容量且不与禁止故障域冲突的主机，优先选取剩余容量最大者。

## 架构与安装

根门面 [`distributed_placement.k`](distributed_placement.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import distributed_placement;`：

```sh
k add kense-labs/k-distributed-placement --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](distributed_placement.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：需求容量 1..5 与禁止可用区 0..3 对 3 台主机共 32 组放置调度。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
