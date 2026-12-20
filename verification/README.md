# 有限域契约验证

- 实现提交 `e2c5b58f687734ba80bb8606855f7f2735315e2b`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 快速傅里叶变换(FFT)基-2 频谱分析器，校验 2 的幂窗口长度，精确计算直流分量 X[0]、奈奎斯特分量 X[N/2] 与总能量。
- [独立判据及枚举](model.k) 生成 4 个观察值，期望为真的有 2 个，为假的有 2 个。
- 输入边界为窗口长度(2/3/4/0)、单位脉冲与常量输入共 24 组 FFT 验证。
- 契约文件 SHA-256 为 `1845ff22e11137d67bc6fee47d7e93d71bf8a9c97fcfe0085f61befe0eae6736`。

## 结果

```text
states: 7 generated, 4 distinct, 0 left on queue, depth 2
actions (times enabled): Done=3 Evaluate=3
VERDICT: PASS
states: 9 generated, 5 distinct, 0 left on queue, depth 2
actions (times enabled): Done=4 Evaluate=4
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !dsp_fft_core::is_pow2(n) || n < 2 || n > 1024 {` 改为 `    if n < 2 || n > 1024 {` 后，第 2 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
