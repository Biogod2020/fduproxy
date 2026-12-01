# 复旦校园代理 1.2

这是 macOS 菜单栏程序「复旦校园代理」的桌面版源码快照。程序使用复旦官方 UIS 登录 aTrust，并在本机提供 SOCKS5 代理。

- macos/ 包含菜单界面和 UIS 登录窗口。
- supervisor/ 包含 Go 后台、健康检查与回归测试源码。
- scripts/ 包含原桌面版的服务控制命令。
- upstream.json 记录协议客户端 zju-connect 的固定上游提交和许可证。

运行目录按当前帐号的家目录解析。PAI HTTP 是默认健康检查，可通过 FDU_PROXY_SSH_HEALTH_TARGET 提供可选的 SSH 检查目标，格式为 host:port。

本仓库是源码归档。需要独立构建和安装时，可参考 [FudanGateway aTrust 的构建说明](https://github.com/Biogod2020/fudan-gateway/tree/main/atrust)。
