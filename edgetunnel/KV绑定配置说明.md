# KV 绑定配置说明（脱敏版）

本项目（cmliu/edgetunnel 2.1）通过 Cloudflare Pages「上传部署」方式上线，
没有使用 wrangler 命令行部署。KV 绑定和环境变量都是在 Cloudflare 控制台
（Pages 项目 → Settings）里配置的，不写在代码文件里。

## 环境变量（Pages → Settings → Environment variables，Production）

| 变量名 | 值 | 说明 |
|---|---|---|
| `UUID` | `<UUID>` | VLESS 节点的身份凭证，连接时鉴权用 |
| `ADMIN` | `<ADMIN_PASSWORD>` | 后台管理面板（/admin）的登录密码 |

注：源码中还会读取若干可选变量（如 `PROXYIP`、`BEST_SUB` 等），
本次部署未设置，保持程序默认行为。

## KV 绑定（Pages → Settings → Bindings）

| 项目 | 值 |
|---|---|
| 绑定变量名 | `KV`（程序写死，不可改名） |
| KV 命名空间名称 | `<KV_NAMESPACE_NAME>` |
| KV 命名空间 ID | `<KV_NAMESPACE_ID>` |

KV 的用途：保存后台配置（订阅 TOKEN 由 UUID 派生并存放在 KV 中）、
节点设置与访问日志。新版 edgetunnel 没有 KV 绑定无法正常工作。

## wrangler.toml 的对应写法（仅供审计对照，本次部署未实际使用）

仓库自带的 `wrangler.toml` 中 KV 段落是被注释掉的示例：

```toml
name = "v20251104"
main = "_worker.js"
compatibility_date = "2025-11-04"
keep_vars = true

#[[kv_namespaces]]
#binding = "KV"
#id = ""
```

若改用 wrangler 部署，等价配置为：

```toml
[[kv_namespaces]]
binding = "KV"
id = "<KV_NAMESPACE_ID>"
```

## 部署信息（脱敏）

- 部署方式：Cloudflare Pages 上传 main.zip（GitHub 仓库 main 分支打包）
- Pages 项目名：`<PAGES_PROJECT_NAME>`
- 生产域名：`<PAGES_PROJECT_NAME>.pages.dev`
- 订阅路径：`/sub?token=<SUB_TOKEN>`（TOKEN 由 UUID 派生，存于 KV）
- 后台路径：`/admin`
