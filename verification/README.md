# 有限域契约验证

- 实现提交 `b96bab53960a22932d934d09de1a9f9646bbdccb`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为高危外部操作分层人工确认策略状态机（低风险自动放行、中风险单签、高风险双签、否决立即阻断）。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 6 个，为假的有 18 个。
- 输入边界为风险等级 0..4、批准票数与否决标志共 24 组状态，绝不放行未达审批门槛的高危操作。
- 契约文件 SHA-256 为 `9321d68d633280eedbf9be358a6dc34114268551b45e5ae2fe7b59907b7b9efc`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if risk < 0 || risk > 2 || approvals < 0 {` 改为 `    if risk < 0 || risk >= 2 || approvals < 0 {` 后，第 16 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
