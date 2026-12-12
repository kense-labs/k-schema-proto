# 有限域契约验证

- 实现提交 `a08be9cd36ae9a80f0479d5fda7eaf7072d0ba63`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为单条 message、普通和 optional 字段、字段编号与名称去重。最多 64 字段，不解析 import、嵌套定义和注释。
- [独立判据及枚举](model.k) 生成 9 个观察值，期望为真的有 4 个，为假的有 5 个。
- 输入边界为编号零、保留区间、最大值、越界和重复字段。
- 契约文件 SHA-256 为 `a70d59c59fed41ce492a65ca11933b7ed5f0e370ee4cff5aefd2f742e665286e`。

## 结果

```text
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if !found || !has || !number || n < 1 || n > 536870911 || (n >= 19000 && n <= 19999) || kind.len > 63 || trim(name).len == 0 || trim(name).len > 63 || m.n >= 64 { return false; }` 改为 `        if !found || !has || !number || n < 1 || n > 536870911 || (n > 19000 && n <= 19999) || kind.len > 63 || trim(name).len == 0 || trim(name).len > 63 || m.n >= 64 { return false; }` 后，第 4 号观察值出现反例。预期 0，实际 1，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
