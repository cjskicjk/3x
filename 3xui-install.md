# 3x-ui 安装教程（中文版）

3x-ui 是 Xray 的网页管理面板，支持 VLESS、VMess、Trojan、Shadowsocks、Hysteria 等协议，面板自带中文界面。

## 快速入门

SSH 登录服务器后执行一键安装：

```bash
bash <(curl -Ls https://raw.githubusercontent.com/mhsanaei/3x-ui/master/install.sh)
```

要安装特定版本，请添加其标签（例如 v3.7.0）：

```bash
bash <(curl -Ls https://raw.githubusercontent.com/mhsanaei/3x-ui/master/install.sh) v3.7.0
```

安装过程中会生成随机的用户名、密码和访问路径，务必记下来。安装完成后，运行命令 `x-ui` 打开管理菜单，可以启动/停止服务、查看或重置登录凭据、管理 SSL 证书等。

## 打开面板并切换中文

1. 浏览器打开：`http://服务器IP:面板端口/访问路径`（端口和路径安装时给出，忘了就 SSH 里运行 `x-ui` 查看）
2. 用安装时生成的用户名密码登录。
3. 进「Settings（设置）」→「Language（语言）」→ 选择「中文（简体）」，保存后刷新页面就是中文界面。

## 防火墙注意

- 面板端口要在服务器防火墙（以及云厂商安全列表/安全组）里放行，否则打不开面板。
- 节点用哪个端口，就放行哪个端口（TCP/UDP 按协议来）。

## 安全建议

1. 登录后立刻改掉默认密码，用户名也改掉。
2. 面板路径保持随机，不要用简单路径。
3. 有域名的话给面板开 SSL（`x-ui` 菜单里有证书管理）。

## 卸载

在 `x-ui` 管理菜单里选卸载。

---

官方仓库：https://github.com/MHSanaei/3x-ui
官方文档：https://docs.sanaei.dev
