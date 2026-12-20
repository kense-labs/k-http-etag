# k-http-etag

K0430 · 实体标签判断 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按原始字节生成 SHA-256 强标签，解析带引号的实体标签列表、通配符和强弱比较。按 If-Match、If-None-Match 顺序判断 304 或 412。If-Range 仅接受单个匹配强标签，日期回退为完整响应。空字符串表示未提供头。严格拒绝列表空元素，至多 128 个标签和 8192 字节。

## 架构与安装

根门面 [`http_etag.k`](http_etag.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import http_etag;`：

```sh
k add kense-labs/k-http-etag --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](http_etag.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：六种当前状态、十种条件、强弱两种模式和两种输出初值，对照预先列出的匹配位图。另测引号内逗号、损坏尾部、条件优先级、摘要和 If-Range。网络传输不在模型内。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
