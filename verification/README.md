# 有限域契约验证

- 实现提交 `6bb081a149008f538f4a064d059f426ccb4ff99b`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为USB 通用串行总线设备枚举器，按类码与在线状态过滤已连接设备，忽略已热拔出句柄。
- [独立判据及枚举](model.k) 生成 20 个观察值，期望为真的有 12 个，为假的有 8 个。
- 输入边界为3 个端口连接状态、USB 设备类码筛选共 36 组总线枚举校验。
- 契约文件 SHA-256 为 `391b0c68a8b88c9f2efdffeec4dc44a6eaa4fbb3f6a22d1fa2ae7caa663c67c2`。

## 结果

```text
states: 39 generated, 20 distinct, 0 left on queue, depth 2
actions (times enabled): Done=19 Evaluate=19
VERDICT: PASS
states: 41 generated, 21 distinct, 0 left on queue, depth 2
actions (times enabled): Done=20 Evaluate=20
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if bus.attached[i] == 1 && (want_class == 0 || bus.classes[i] == want_class) {` 改为 `        if want_class == 0 || bus.classes[i] == want_class {` 后，第 1 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
