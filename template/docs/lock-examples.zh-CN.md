# 双模式平台固定版本示例（0014 §6）

[English](./lock-examples.md) | **中文**

离线（气隙）：将 tarball 放到 `artifacts/`，使用相对路径。  
在线：固定公开 findesk-std Release URL（相同字节 + integrity）。

优先把 Release 资产 `findesk-desktop-sdk-<ver>.lock.snippet.json` 拷进
`findesk.lock.json`。snippet 里可能还有已 bake 的组件标签说明
（`findeskCore` / `finclaw` / `finsafe` / `officecli`）— 仅供运维对照；二进制已在
桌面 SDK tarball 内。**不要**把 `artifact` 指到 git 分支或「最新 main」归档 URL。

## 离线 — findesk.lock.json

```json
{
  "schemaVersion": 1,
  "findesk": {
    "package": "findesk-desktop-sdk",
    "version": "2.1.54",
    "artifact": "artifacts/findesk-desktop-sdk-2.1.54.tar.gz",
    "integrity": "sha256-REPLACE_WITH_DIGEST"
  }
}
```

## 在线 — findesk.lock.json

```json
{
  "schemaVersion": 1,
  "findesk": {
    "package": "findesk-desktop-sdk",
    "version": "2.1.54",
    "artifact": "https://github.com/finogeeks/findesk-std/releases/download/v2.1.54/findesk-desktop-sdk-2.1.54.tar.gz",
    "integrity": "sha256-REPLACE_WITH_DIGEST"
  }
}
```

从对应 Release 上的 `.lock.snippet.json` 或 `.sha256` 资产复制 `integrity`
（必要时给十六进制摘要加 `sha256-` 前缀）。
