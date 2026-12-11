# findesk-std

[English](./README.md) | **中文**

面向白标 **分发仓库（distribution repository）** 的公开 **FinDesk 桌面打包 SDK** 产物渠道。

本仓库提供 **GitHub Release 资产**、一份 **分发仓库模板**，以及简短的运维说明。**不包含** FinDesk 应用源码。

| | |
| --- | --- |
| **私有产品源码** | FinDesk 平台（不在此发布） |
| **公开 SDK 摄入** | **本仓库** — `finogeeks/findesk-std` |

## 创建分发仓库

从已发布的模板脚手架（无需 FinDesk 单体仓库）：

```bash
npx degit finogeeks/findesk-std/template findesk-dist-acme
cd findesk-dist-acme
bash scripts/init-identity.sh \
  --tenant-id acme \
  --distribution-id acme-advisory-cn \
  --config-home acme \
  --app-id com.acme.desk \
  --product-name "Acme Desk"
```

然后：

1. 用 Release 的 `.lock.snippet.json` 写入 `findesk.lock.json`（URL + `sha256-…`，
   **不要**钉 git 分支）。见下文。
2. 替换 `pack/assets/`（logo；发货建议用专用安装包图标）。
3. 审阅 `pack/tenant.json`：`release.version`、Hub、`policy.computerUse`、信任区。
4. 审阅 `pack/finsafe/windows-security.yaml`（必须是本产品 `security_domain_id`，
   不要用 `findesk.shared` / `finsafe.shared`）。
5. 运行：

```bash
bun run doctor
bun run materialize
bun run start
```

发安装包前：升 `release.version`（与根目录 `package.json` 的 `version` 同号）、换成生产
`signingProfile`，需要时再配在线更新（[update-feed](./template/docs/update-feed.zh-CN.md)）。

| 检查项 | 文档 |
| --- | --- |
| SDK pin | [getting-started](./template/docs/getting-started.zh-CN.md) · [lock-examples](./template/docs/lock-examples.zh-CN.md) |
| Windows FinSAFE + 打包 | [packaging](./template/docs/packaging.zh-CN.md) |
| Hub URL | [hub-urls](./template/docs/hub-urls.zh-CN.md) |
| 在线更新 | [update-feed](./template/docs/update-feed.zh-CN.md) |
| 私有插件 / 智能体 MCP | [plugin-tools](./template/docs/plugin-tools.zh-CN.md) |

模板文档见 [`template/docs/`](./template/docs/)（[中文索引](./template/docs/README.zh-CN.md)），
含 Hub URL、[`telemetry`](./template/docs/telemetry.zh-CN.md)（Sentry / OTLP pack 配置）、
[`plugin-system`](./template/docs/plugin-system.zh-CN.md)（L1/L2/L3 与运行时 2.0）、
[`plugin-developer-guide`](./template/docs/plugin-developer-guide.zh-CN.md)
（脚手架 → MCP → doctor），
[`plugin-tools`](./template/docs/plugin-tools.zh-CN.md)（插件 MCP：`ctx.tools` 声明 vs
`agentSeed` 挂载），以及
[`update-feed`](./template/docs/update-feed.zh-CN.md)（在线升级源与发布适配器）。
脚手架后的 Agent 技能：`dist-packaging`、`dist-private-plugin`（见 `template/AGENTS.md`）。

本仓库（`findesk-std`）是 **SDK + 模板摄入通道**，不是某个白标产品样板。品牌、私有插件、
智能体种子在各自的分发仓库里。

持有私有 checkout 的 FinDesk 工程师可使用等价命令：

`bun run findesk new-distribution-repo …`（同一模板 + `init-identity.sh`）。

## 你将获得什么（Releases）

每个打了 `v<semver>` 标签的 [GitHub Release](https://github.com/finogeeks/findesk-std/releases) 通常包含：

| 资产 | 用途 |
| ----- | ------- |
| `findesk-desktop-sdk-<semver>.tar.gz` | 可重定位的打包 SDK（Electron 应用源、一等插件/壳、`findesk` CLI、打包脚本） |
| `findesk-desktop-sdk-<semver>.sha256` | 摘要文件（`<hex>  <filename>`） |
| `findesk-desktop-sdk-<semver>.lock.snippet.json` | 可复制进分发仓库 `findesk.lock.json` 的字段 |
| `findesk-desktop-sdk-<semver>.manifest.json` | 构建元数据（git SHA 与内置组件版本） |
| `SHA256SUMS` | 整次 Release 的校验和 |

已发布桌面三元组的 FinDesk 核心运行时**已烘焙进 SDK**（见 Release
manifest）。其余 prepare 阶段拉取由 SDK 工具处理——你**不需要**单独的产品源码 checkout。

## 在分发仓库中固定版本（在线）

```json
{
  "schemaVersion": 1,
  "findesk": {
    "package": "findesk-desktop-sdk",
    "version": "2.1.54",
    "artifact": "https://github.com/finogeeks/findesk-std/releases/download/v2.1.54/findesk-desktop-sdk-2.1.54.tar.gz",
    "integrity": "sha256-<64-hex-chars>"
  }
}
```

从对应的 `.lock.snippet.json` 或 `.sha256` 资产复制 `integrity`（使用 `sha256-` 前缀）。

## 在线升级

分发仓库可以发布更新源，已安装的 FinDesk 应用会检查它并下载新版本。GitHub Releases 只是其中一种托管方式。同一条发布路径还支持兼容 S3 的对象存储（包括阿里云 OSS）、rsync、本地或挂载目录，以及由你们自己的流水线完成上传（`external`）。

在 `pack/tenant.json` 中配置：

- `release.channel`：`stable` 或 `beta` 打开 updater；`internal` 或 `none` 关闭。
- `release.onlineUpdate`：已安装应用从哪里读取更新源。
  - `githubRepo`：GitHub Releases 的公开 `owner/repo`。
  - `feedUrl`：通用 HTTPS 源。两者同时存在时，使用 `feedUrl`。
- `release.publish.adapter`：发布命令把更新源上传到哪里。取值为 `github`、`s3`、`rsync`、`file` 或 `external`。

对象存储示例：

```json
"release": {
  "channel": "stable",
  "onlineUpdate": {
    "feedUrl": "https://updates.example.com/mydistro"
  },
  "publish": {
    "adapter": "s3",
    "bucket": "example-updates",
    "prefix": "mydistro",
    "endpoint": "https://oss-cn-hangzhou.aliyuncs.com",
    "region": "cn-hangzhou"
  }
}
```

密钥不要写进 pack，只通过环境变量提供：`github` 用 `GH_TOKEN`；`s3` 用 `AWS_ACCESS_KEY_ID`、`AWS_SECRET_ACCESS_KEY`，以及可选的 `AWS_SESSION_TOKEN`；`rsync` 用 `RSYNC_SSH_KEY` 或 ssh-agent。`file` 不需要凭据。`external` 会跳过上传，改由你们自己的流水线完成。

脚手架可以写入这块配置。`--update-origin` 取 `github`、`generic`、`external` 或 `none`。使用 `generic` 时，把 `--publish-adapter` 设为 `s3`、`rsync` 或 `file`。

`bun run dist` 之后，在分发仓库根目录发布更新源：

```bash
bun run publish:online-update -- --out-dir "$FINDESK_PLATFORM/out" --dry-run
bun run publish:online-update -- --out-dir "$FINDESK_PLATFORM/out"
```

要通过这些适配器发布，`findesk.lock.json` 必须固定 findesk-std 2.1.41 或更新版本。目录布局、各平台下载的 channel 文件和冒烟检查见 [update-feed](./template/docs/update-feed.zh-CN.md)。

## 离线 / 气隙环境

将同一 `.tar.gz` 下载一次，放到分发仓库的 `artifacts/` 下，并在 lock 中使用**相对路径**
而非 HTTPS URL。`integrity` 仍须与发布摘要一致。

## 许可 / 访问

Release 归档面向 FinDesk 白标合作伙伴与运维方发布。产品源码与商务条款仍归凡泰极客 /
你的分发协议约束——本仓库是**产物渠道**，不是开源单体镜像。