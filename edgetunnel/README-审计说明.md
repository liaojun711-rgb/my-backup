# EdgeTunnel 2.1 部署文件导出 — 安全审计说明

导出时间：2026-12-04
导出目的：供外部安全审计（如上传给其他 AI / 审计人员）审阅代码与配置。

## 文件清单

| 文件 | 说明 |
|---|---|
| `_worker.js` | Worker 完整源代码，与线上部署完全一致的原始文件（约 5.2 MB，为打包后的单文件） |
| `wrangler.toml` | 仓库自带配置文件（原文），其中 KV 段落为注释示例 |
| `KV绑定配置说明.md` | 本次部署实际的 KV 绑定与环境变量说明（脱敏版） |
| `README.md` / `CHANGELOG` / `LICENSE` | 上游项目原文文档 |

## 来源

- 上游仓库：github.com/cmliu/edgetunnel（main 分支，2.1 版本）
- 部署包：该仓库的 main.zip，2026-12-04 下载后原样上传到 Cloudflare Pages，
  未对代码做任何修改。

## 脱敏处理与核查结果

导出前已对全部文件做敏感信息扫描，核查对象包括：

- 真实 UUID、ADMIN 管理员密码、订阅 Token、Cloudflare 账号邮箱、
  KV 命名空间真实 ID

核查结果：**上述真实值均未出现在任何代码或配置文件中**（计数为 0）。
原因是本项目的敏感信息全部存放在 Cloudflare 控制台的环境变量与
绑定设置里，不落到代码文件。因此 `_worker.js` 与 `wrangler.toml`
为原文导出；说明文档中涉及标识的位置已统一替换为占位符
（`<UUID>`、`<ADMIN_PASSWORD>`、`<KV_NAMESPACE_ID>` 等）。

注意：源码中可能出现上游作者写死的示例值、公共优选 IP、第三方
接口地址等，那些是公开代码的一部分，不是本部署的真实凭证。

## 给审计者的关键事实

1. 程序通过 `env.UUID`、`env.ADMIN` 读取凭证，通过 `env.KV` 访问 KV 存储。
2. 协议实现：VLESS over WebSocket + TLS，运行在 Cloudflare Pages/Workers 运行时。
3. 订阅 Token 由 UUID 派生并保存在 KV 中，订阅路径为 `/sub?token=<SUB_TOKEN>`。
4. 本次导出为只读复制，未修改、未重新部署线上项目，未改动任何线上配置。
