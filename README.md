# k-device-usb

K1122 · 通用串行总线 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

USB 通用串行总线设备枚举器，按类码与在线状态过滤已连接设备，忽略已热拔出句柄。

## 架构与安装

根门面 [`device_usb.k`](device_usb.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import device_usb;`：

```sh
k add kense-labs/k-device-usb --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](device_usb.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：3 个端口连接状态、USB 设备类码筛选共 36 组总线枚举校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
