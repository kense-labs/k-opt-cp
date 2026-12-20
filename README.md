# k-opt-cp

K1669 · 约束规划 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有限域约束规划（CP）边界弧一致传播器（x + y = target），收紧变量区间并在域清空时报告不可行。

## 架构与安装

根门面 [`opt_cp.k`](opt_cp.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import opt_cp;`：

```sh
k add kense-labs/k-opt-cp --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](opt_cp.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：变量初始上下界与和目标值共 32 组状态，验证传播后区间满足精确可达性。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
