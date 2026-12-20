# k-vcs-log

K0932 · 提交历史过滤 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

提交历史链遍历与过滤器，支持最大输出条数限制与 --no-merges 过滤，并检测提交父指针环路防止无限循环。

## 架构与安装

根门面 [`vcs_log.k`](vcs_log.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vcs_log;`：

```sh
k add kense-labs/k-vcs-log --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](vcs_log.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：历史链长度、合并标志、max_count 限制与环路拓扑共 32 组遍历过滤校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
