# k-agent-approvals

K1779 · 外部操作确认流程 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

高危外部操作分层人工确认策略状态机（低风险自动放行、中风险单签、高风险双签、否决立即阻断）。

## 架构与安装

根门面 [`agent_approvals.k`](agent_approvals.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import agent_approvals;`：

```sh
k add kense-labs/k-agent-approvals --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](agent_approvals.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：风险等级 0..4、批准票数与否决标志共 24 组状态，绝不放行未达审批门槛的高危操作。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
