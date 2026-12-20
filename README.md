# k-render-shader

K1467 · 着色器编译接口 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 着色器编译校验与资源静态分析器，验证阶段(Vertex/Fragment/Compute)、入口名非空与计算工作组上限(<=1024)。

## 架构与安装

根门面 [`render_shader.k`](render_shader.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import render_shader;`：

```sh
k add kense-labs/k-render-shader --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](render_shader.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：着色器阶段(0..3)、入口名空/非空与计算工作组大小共 24 组验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
