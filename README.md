# k-http-etag

K0430 · 实体标签判断 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按原始字节生成 SHA-256 强标签，解析带引号的实体标签列表、通配符和强弱比较。按 If-Match、If-None-Match 顺序判断 304 或 412。If-Range 仅接受单个匹配强标签，日期回退为完整响应。空字符串表示未提供头。严格拒绝列表空元素，至多 128 个标签和 8192 字节。

## 使用与验证

在消费项目运行 `k add kense-labs/k-http-etag` 和 `k lock`，然后在源码中使用 `import http_etag;`。

[实现](http_etag.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

六种当前状态、十种条件、强弱两种模式和两种输出初值，对照预先列出的匹配位图。另测引号内逗号、损坏尾部、条件优先级、摘要和 If-Range。网络传输不在模型内。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
