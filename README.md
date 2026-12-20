# k-inference-sampler

K1735 · 令牌采样策略 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

温度缩放与 Top-K 截断令牌采样器，支持温度=0 确定性贪婪解码并保证采样令牌必在 Top-K 集合内。

## 架构与安装

根门面 [`inference_sampler.k`](inference_sampler.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import inference_sampler;`：

```sh
k add kense-labs/k-inference-sampler --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](inference_sampler.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：温度（0/正/负）、Top-K 边界与确定性分位 u ∈ [0, 1) 共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
