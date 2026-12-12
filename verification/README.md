# 有限域契约验证

- 实现提交 `1c62f24820c3604c19ac83764c3aebd63a75b23a`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按原始字节生成 SHA-256 强标签，解析带引号的实体标签列表、通配符和强弱比较。按 If-Match、If-None-Match 顺序判断 304 或 412。If-Range 仅接受单个匹配强标签，日期回退为完整响应。空字符串表示未提供头。严格拒绝列表空元素，至多 128 个标签和 8192 字节。
- [独立判据及枚举](model.k) 生成 240 个观察值，期望为真的有 168 个，为假的有 72 个。
- 输入边界为六种当前状态、十种条件、强弱两种模式和两种输出初值，对照预先列出的匹配位图。另测引号内逗号、损坏尾部、条件优先级、摘要和 If-Range。网络传输不在模型内。
- 契约文件 SHA-256 为 `4dab20e8ce59e13201a2968cf1a9532dbbdfa4f887dd210d734b8a94588632e5`。

## 结果

```text
states: 479 generated, 240 distinct, 0 left on queue, depth 2
actions (times enabled): Done=239 Evaluate=239
VERDICT: PASS
states: 481 generated, 241 distinct, 0 left on queue, depth 2
actions (times enabled): Done=240 Evaluate=240
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `!weak && !soft` 改为 `!weak || !soft` 后，第 50 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
