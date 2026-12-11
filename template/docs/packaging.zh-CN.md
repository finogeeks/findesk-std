# 打包安装程序

[English](./packaging.md) | **中文**

## 为何 `dist` 前必须 `materialize`

Vite 会从已解析 SDK 树内联 `__FINDESK_BRAND__`：

`packages/desktop/.materialized/<distribution-id>.brand.json`

若该文件缺失，打包应用仍会嵌入 `VITE_FINDESK_FLAVOR=<your-id>`，但无法启动
静态 SKU 注册表中没有的私有分发 id — 运行时错误：

```text
Unknown distribution: "<id>". Known: consumer-hk, findesk-classic, opc-advisory
```

`scripts/dist.sh` 会自动运行 `materialize`。优先走该路径，不要手工直接调
平台 `dist` 二进制。

## 命令

```bash
bun run materialize
bun run dist -- --mac --arm64 --pack-only   # Vite 打包冒烟（更快）
bun run dist -- --mac --arm64               # DMG / zip（发版需本地签名配置）
# 真实 dist 之后发布 electron-updater 源（提案 0032）：
# bun run publish:online-update -- --out-dir "$FINDESK_PLATFORM/out" --dry-run
```

在线升级发布（GitHub / S3 / rsync / file）见 [update-feed.zh-CN.md](./update-feed.zh-CN.md)。

`--` 之后的参数透传给平台构建器（`--win`、`--linux`、架构标志等）。

## 输出

位于已解析 SDK 下（见 [local-paths.zh-CN.md](./local-paths.zh-CN.md)）：

```text
out/mac-arm64/<App>.app
out/<Product>-<distribution-id>-<version>-mac-arm64.dmg
out/<Product>-<distribution-id>-<version>-mac-arm64.zip
```

确切产品名 / 可执行文件名来自 pack + SDK 的 electron-builder 配置。

## Windows FinSAFE 候选配置

**finsafe 二进制**随桌面 SDK 提供（`resources/bundled-finsafe/`，findesk-std ≥ 2.1.26）。
**Windows 策略 YAML** 由本分发仓持有：

```text
pack/finsafe/windows-security.yaml
```

`init-identity.sh` 将 `security_domain_id` 写成 `<tenantId>.shared`。`start` /
`dist` 通过 `FINSAFE_WINDOWS_CANDIDATE` 加载该文件，并拒绝库存域名
（`findesk.shared`、`finsafe.shared`、脚手架 `example.shared`）。`dist` 会把该
文件拷进 SDK 树的 `resources/finsafe/windows-security.yaml` 再打安装包，结束后
恢复 SDK 默认文件。

发 Windows 包前按客户收紧 filesystem 规则。策略骨架与 FinDesk 库存候选一致；
应只改域名与客户差异项。

## 检查清单

- [ ] `findesk.lock.json` 的 `artifact` + `integrity` 匹配
- [ ] 附近无 FinDesk 源码时 `bun run doctor` 仍成功
- [ ] `pack/finsafe/windows-security.yaml` 使用本产品的 `security_domain_id`
- [ ] 已升 `release.version`，且与 `package.json` 的 `version` 相同
- [ ] 发货构建的 `signingProfile` 已是生产配置（不是 `development`）
- [ ] `bun run dist` 完成（会先 materialize，并注入 FinSAFE 候选）
- [ ] 窗口标题 / `configHome` 与 `pack/tenant.json` 一致
- [ ] Hub URL（若配置）：`materialize` 打印 `chatkitHub` / `finskills` — 见 [hub-urls.zh-CN.md](./hub-urls.zh-CN.md)
- [ ] 遥测（若配置）：`doctor` 接受 DSN；在你们的 Sentry 做 staging 冒烟 — 见 [telemetry.zh-CN.md](./telemetry.zh-CN.md)
- [ ] 打包后 Dock / 任务栏图标与名称符合品牌（非 Electron / FinDesk 默认）
- [ ] `plugins.enable` / `plugins.private` 中的私有插件启动后可见

## 安装包图标

可选：`pack/tenant.json` → `brand.assets`：`macIcon`、`windowsIcon`、`linuxIcon`。
省略时，`materialize` 从 `logo` 合成到 `.materialized/<id>/icons/`。
生产发货建议使用专用正方形图标。

## `release.version` 与签名

- **版本号：** 保持 `pack/tenant.json` → `release.version` 与根目录 `package.json` 的
  `version` 相同。每次要替换已发出安装包的构建前，两者都升 semver。缺少
  `release.version` 时安装包会退回 SDK 版本 — 不能当作本分发的发布号。
- **`signingProfile`：** 脚手架用 `development` 只适合本地冒烟。发货构建需要 FinDesk
  （或你们组织）签发的生产签名 / 公证配置。凭证只放环境变量 / CI secrets，不要写进
  `pack/`。
- **在线更新：** 正式 `dist` 之后见 [update-feed.zh-CN.md](./update-feed.zh-CN.md)。
  升主/次版本时，替换上一版安装包前可能还要过你们舰队约定的验收门禁（问 FinDesk 对接人）。

## 排查

| 现象 | 可能原因 |
| ------- | ------------ |
| `Unknown distribution` | 未 materialize / 缺少 `.brand.json` |
| Integrity mismatch | lock 中 tarball 或摘要错误 |
| `aioncore binary not found` / 对 Geeksfino/findesk-core curl 404 | 该架构未 bake、错误的 `FINDESK_PLATFORM`，或损坏的 `~/.cache/findesk/platforms/<version>` — 见下方清单。正常 findesk-std pin **不需要** Geeksfino `GH_TOKEN`。 |
| `finsafe binary not configured` / 沙箱不可用 / FinSAFE 拒绝导致 LLM 配置失败 | findesk-std **< 2.1.26** 未含 `bundled-finsafe` / `bundled-finclaw`。将 lock 升到 ≥ 2.1.26；本地迭代可用 `FINDESK_PLATFORM=<findesk monorepo>` 并先 `bun run prepare:findesk`。见技能 `dist-packaging`。 |
| `white-label FinSAFE candidate missing` / 仍落在 `findesk.shared` | 补全 `pack/finsafe/windows-security.yaml`（`init-identity`）；不要留着 `example.shared`。 |
| 索要 Geeksfino `GH_TOKEN` | 覆盖了 SDK 已 bake 的后端版本，或私有 URL 未设 `FINDESK_ARTIFACT_TOKEN` |
| UI 中缺少插件 | id 未进 `pack/tenant.json` 的 `plugins.enable`，或包缺少 `findesk.pluginId` |

### `dist` 期间 aioncore / 私有仓库 404

findesk-std SDK 已自带 `resources/bundled-aioncore/<platform-arch>/`。`dist` 复用该树；
仅在复用失败时访问 GitHub。

1. 确认解析到的平台是 **SDK 解压目录**，而非 FinDesk 单体：
   ```bash
   echo "$FINDESK_PLATFORM"
   test -f "$FINDESK_PLATFORM/resources/bundled-aioncore/darwin-arm64/aioncore"
   ```
2. 针对你正在打包的架构（`--mac --x64` → `darwin-x64`，`--mac --arm64` → `darwin-arm64`）检查：
   ```bash
   ls "$FINDESK_PLATFORM/resources/bundled-aioncore/darwin-x64/"
   # 期望：aioncore  manifest.json  （异架构上 managed-resources 可选）
   cat "$FINDESK_PLATFORM/resources/bundled-aioncore/darwin-x64/manifest.json"
   # version 须匹配 package.json aioncoreVersion / findesk.lock findeskCore.version
   ```
3. 若缺失或版本不对，清 pin 缓存并按 `findesk.lock.json` 重新解析：
   ```bash
   unset FINDESK_PLATFORM
   rm -rf ~/.cache/findesk/platforms/<sdk-version>
   bun run doctor
   ```
4. 尽量用本机架构（Apple Silicon 上 `--mac --arm64`）。跨架构（arm64 上 `--x64`）在 SDK bake 含该架构时仍可用。
5. 仅有权访问私有 `Geeksfino/findesk-core` 的 FinDesk 工程师应设 `GH_TOKEN` 并用 `gh` 强制下载；浏览器 `curl` 对私有资产即使带 token 也会 404。
