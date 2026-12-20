# k-dsp-fft

K1561 · 快速傅里叶变换 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 快速傅里叶变换(FFT)基-2 频谱分析器，校验 2 的幂窗口长度，精确计算直流分量 X[0]、奈奎斯特分量 X[N/2] 与总能量。

## 架构与安装

根门面 [`dsp_fft.k`](dsp_fft.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import dsp_fft;`：

```sh
k add kense-labs/k-dsp-fft --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](dsp_fft.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：窗口长度(2/3/4/0)、单位脉冲与常量输入共 24 组 FFT 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
