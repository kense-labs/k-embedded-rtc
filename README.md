# k-embedded-rtc

K1147 · 实时时钟驱动接口 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

实时时钟（RTC）驱动读取器，校验晶振运行态与 BCD/十进制时分秒合法范围，换算当日秒数。

## 架构与安装

根门面 [`embedded_rtc.k`](embedded_rtc.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import embedded_rtc;`：

```sh
k add kense-labs/k-embedded-rtc --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](embedded_rtc.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：晶振状态、时/分/秒边界值共 36 组 RTC 时间读数校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
