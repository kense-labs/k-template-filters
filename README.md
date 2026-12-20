# k-template-filters

K0378 · 格式化过滤器 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

链式模板过滤器管道，支持 trim | lower | upper | escape_html | reverse 顺序求值，严格拒绝未知过滤器名。

## 架构与安装

根门面 [`template_filters.k`](template_filters.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import template_filters;`：

```sh
k add kense-labs/k-template-filters --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](template_filters.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖单/多过滤器链、合法与未知过滤器名及 HTML 字符转义共 24 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
