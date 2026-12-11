# Changelog

Public release notes for `finogeeks/findesk-std` desktop SDK artifacts.

Format follows [Keep a Changelog](https://keepachangelog.com/). Versions match the FinDesk SDK semver published as the GitHub Release tag on this repository.

## [Unreleased]

## [2.1.55] - 2026-12-11

### Changed

- Pin `finclawVersion` → `v0.15.1`. Turn endings carry a stable stop source, including when a stream ends without a visible terminal frame. Unanswered clarification cards expire on their own, and cancelling a pending card ends the wait promptly.
- Pin `finsafeVersion` → `v0.11.90`.

### Bundled components

- `findesk-core`: `v0.1.60-findesk-core.12`
- `finclawVersion`: `v0.15.1`
- `finsafeVersion`: `v0.11.90`
- `officecliVersion`: `v1.0.145`

## [2.1.54] - 2026-12-11

### Changed

- Pin `findesk-core` to `v0.1.60-findesk-core.12`.
- Baked desktop runtimes are Mac Apple silicon, Mac Intel, and Windows x64. Linux is not included in this package.

### Bundled components

- `findesk-core`: `v0.1.60-findesk-core.12`
- `finclawVersion`: `v0.15.0`
- `finsafeVersion`: `v0.9.41`
- `officecliVersion`: `v1.0.145`

## [2.1.53] - 2026-10-10

### Changed

- Pin `finclawVersion` → `v0.14.3` (opted-in MCP tool screenshots reach the
  next vision request; paired `finogeeks/finclaw-cli` v0.14.3). Computer use
  stays off unless the tenant pack sets `policy.computerUse`.

### Bundled components

- `findesk-core`: `v0.1.60-findesk-core.10`
- `finclawVersion`: `v0.14.3`
- `finsafeVersion`: `v0.9.41`
- `officecliVersion`: `v1.0.145`

## [2.1.52] - 2026-10-10

### Changed

- Pin `aioncoreVersion` → `v0.1.60-findesk-core.10` (host computer-use MCP
  injection for ACP / finclaw sessions, revocation on consent-off). Computer use stays
  off unless the tenant pack sets `policy.computerUse`.

### Bundled components

- `aioncoreVersion`: `v0.1.60-findesk-core.10`
- `finclawVersion`: `v0.12.8`
- `finsafeVersion`: `v0.9.41`
- `officecliVersion`: `v1.0.145`

## [2.1.51] - 2026-09-17

### Changed

- Pin `aioncoreVersion` → `v0.1.60-findesk-core.9` (Windows ACP host MCP:
  `move_match` / `conversation_cron` / Pi `--exclude-tools bash`).

### Bundled components

- `aioncoreVersion`: `v0.1.60-findesk-core.9`
- `finclawVersion`: `v0.12.8`
- `finsafeVersion`: `v0.9.41`
- `officecliVersion`: `v1.0.145`

## [2.1.50] - 2026-09-11

### Changed

- Pin `aioncoreVersion` → `v0.1.60-findesk-core.8`.

### Added

- Host Capability Gateway: plugins declare `hostCapabilities` on
  `findesk.sidecars[]`; v1 catalog is `extract` only — loopback gateway with
  per-plugin token, `dataRoot` jail, and `@findesk/sdk/sidecar/hostCapabilities`.
  Distros bump the SDK pin and sidecar `versionPin` to consume. Adapter POSTs
 . Scanned PDF OCR still requires `bundled-ocr` in the
  installer extraResources tree (Win x64 / Mac arm64); Linux has no native OCR
  and fails closed with `ocr_backend_unavailable`.

### Bundled components

- `aioncoreVersion`: `v0.1.60-findesk-core.8`
- `finclawVersion`: `v0.12.8`
- `finsafeVersion`: `v0.9.41`
- `officecliVersion`: `v1.0.145`

## [2.1.49] - 2026-09-02

### Changed

- Product default: `AIONCORE_FINCLAW_LAZY=1` (`finclaw serve --lazy`).
  Set `AIONCORE_FINCLAW_LAZY=0` for eager serve.
- Pin `finsafeVersion` → `v0.9.41`. Keep `aioncoreVersion` at
  `v0.1.60-findesk-core.7`.

### Bundled components

- `aioncoreVersion`: `v0.1.60-findesk-core.7`
- `finclawVersion`: `v0.12.8`
- `finsafeVersion`: `v0.9.41`
- `officecliVersion`: `v1.0.145`

## [2.1.48] - 2026-09-02

### Added

- Forward host `AIONCORE_FINCLAW_LAZY` into aioncore; packaged app does not
  set it.

### Fixed

- Label Excel chart values and keep sheet tabs visible.

### Changed

- Pin `aioncoreVersion` → `v0.1.60-findesk-core.7`.
- Pin `finclawVersion` → `v0.12.8`. FinSAFE stays `v0.9.37`.

### Bundled components

- `aioncoreVersion`: `v0.1.60-findesk-core.7`
- `finclawVersion`: `v0.12.8`
- `finsafeVersion`: `v0.9.37`
- `officecliVersion`: `v1.0.145`

## [2.1.47] - 2026-09-01

### Fixed

- Copilot session MCP attach and per-surface conversations so plugin BFF
  tools reach the model.

### Changed

- Pin `aioncoreVersion` → `v0.1.60-findesk-core.6`.
- Pin `finclawVersion` → `v0.12.7`. FinSAFE stays `v0.9.37`.

### Bundled components

- `aioncoreVersion`: `v0.1.60-findesk-core.6`
- `finclawVersion`: `v0.12.7`
- `finsafeVersion`: `v0.9.37`
- `officecliVersion`: `v1.0.145`

## [2.1.46] - 2026-09-01

### Added

- Sidecar `injectHostLlm: "optional"` for capture/authoring processes.
- Plugin `host.conversation.start` / `followUp` without opening chat.

### Fixed

- Optional-LLM sidecar JWT projection; skills install on hired instances.
- Guid ACP first-turn model gate; office preview when file-watch is down.

### Changed

- Template lock-bump checklist harvests `template/docs/` + skills into
  existing distros. Root README lists `docs/plugin-tools.md`.
- Template adds plugin-system overview and developer guide (EN+ZH).
- Pin `aioncoreVersion` → `v0.1.60-findesk-core.4`.
- Pin `finclawVersion` → `v0.12.6`. FinSAFE stays `v0.9.37`.

### Bundled components

- `aioncoreVersion`: `v0.1.60-findesk-core.4`
- `finclawVersion`: `v0.12.6`
- `finsafeVersion`: `v0.9.37`
- `officecliVersion`: `v1.0.145`

## [2.1.45] - 2026-08-26

### Added

- Bundle `officecli` sidecar (`officecliVersion` `v1.0.145`) next to
  finclaw/finsafe.

### Fixed

- Pack-host Python/Git Bash bootstrap on Windows.
- Pin FinClaw → `v0.12.5` so loopback plugin MCP (for example
  `core-market`) starts when exec WAN is denied.
- Keep checksum-verified `officecli` when `--version` cannot run on the
  Linux pack host.

### Changed

- Pin `aioncoreVersion` → `v0.1.60-findesk-core.3`.
- Pin `finclawVersion` → `v0.12.5`. FinSAFE stays `v0.9.37`.

### Bundled components

- `aioncoreVersion`: `v0.1.60-findesk-core.3`
- `finclawVersion`: `v0.12.5`
- `finsafeVersion`: `v0.9.37`
- `officecliVersion`: `v1.0.145`

## [2.1.44] - 2026-08-26

### Fixed

- Distro `bun run doctor` loads private plugin `toolEndpoint` declarations
  (alias `@findesk/sdk` from the extracted SDK). FinClaw-native
  `sessionToolDeny` names warn instead of error.

### Bundled components

- `aioncoreVersion`: `v0.1.60-findesk-core.1`
- `finclawVersion`: `v0.12.4`
- `finsafeVersion`: `v0.9.37`

## [2.1.43] - 2026-08-26

### Added

- Plugin tool surface : plugins declare Guid/agent tools via
  `ctx.tools`; distros attach catalog MCP names in `agentSeed`. Public how-to:
  `template/docs/plugin-tools.md` (EN) and `plugin-tools.zh-CN.md` .

### Fixed

- Renderer launch-failed reload storms, HTML preview path traversal, ACP
  relative images, and web-host LAN/upload/PREBUILDS_ONLY fixes .

### Changed

- Keep `aioncoreVersion` at `v0.1.60-findesk-core.1`, `finclawVersion` at
  `v0.12.4`, and `finsafeVersion` at `v0.9.37` (no core rebake this cycle).

### Bundled components

- `aioncoreVersion`: `v0.1.60-findesk-core.1`
- `finclawVersion`: `v0.12.4`
- `finsafeVersion`: `v0.9.37`

## [2.1.42] - 2026-08-25

### Added

- Guid fleet MCP wildcard (`sessionMcpAttachments["*"]`), sidecar Bearer
  on product-wired upsert, and Guid landing prefill . White-label
  boards can attach a product MCP to every hired Guid session.
- FinClaw continuation UX .
- DeepSeek Harness catalog ACP; Codex denied in the runtime catalog .

### Fixed

- ShadowView heading-size markup  and Arco Spin vertical centering
  .
- Streaming markdown / finish-stamp alignment with `contentPhase` .

### Changed

- Pin `finclawVersion` → `v0.12.4`.
- Keep `aioncoreVersion` at `v0.1.60-findesk-core.1` and `finsafeVersion`
  at `v0.9.37` (no core rebake this cycle).

### Bundled components

- `aioncoreVersion`: `v0.1.60-findesk-core.1`
- `finclawVersion`: `v0.12.4`
- `finsafeVersion`: `v0.9.37`

## [2.1.41] - 2026-08-20

### Added

- Generic update origin : pluggable publish adapters
  (`github` / `s3` / `rsync` / `file` / `external`) behind `--publish` on
  the existing `publishOnlineUpdate.ts` CLI. Distros configure
  `release.publish` (non-secret); the 0027 prepare-only path stays when
  `--publish` is omitted. Publish-time signature gate, doctor
  update-origin checks + `--probe` .
- Structured question card for `AskUserQuestion` .

### Fixed

- Shared Skill Hub install allowlist; unpackaged white flash .
- GitHub Issues when git remote is named Origin .

### Changed

- Keep `aioncoreVersion` at `v0.1.60-findesk-core.1`.
- Keep `finclawVersion` at `v0.11.6` and `finsafeVersion` at `v0.9.37`.

### Bundled components

- `aioncoreVersion`: `v0.1.60-findesk-core.1`
- `finclawVersion`: `v0.11.6`
- `finsafeVersion`: `v0.9.37`

## [2.1.40] - 2026-08-19

### Added

- Online-update feed contract : shared `updateChannel` matrix,
  `${executableName}` installer names, and `publishOnlineUpdate.ts` which
  dual-writes `latest-arm64-mac.yml`, rewrites hyphen/dot urls onto disk
  names, and uploads only yml-referenced assets plus required channel files
  .

### Fixed

- Quit no longer warns `FinclawCronSync` `fetch failed` after aioncore has
  already stopped .

### Changed

- Keep `aioncoreVersion` at `v0.1.60-findesk-core.1`.
- Keep `finclawVersion` at `v0.11.6` and `finsafeVersion` at `v0.9.37`.

### Bundled components

- `aioncoreVersion`: `v0.1.60-findesk-core.1`
- `finclawVersion`: `v0.11.6`
- `finsafeVersion`: `v0.9.37`

## [2.1.39] - 2026-08-19

### Added

- In-app agent browser tabs (single-target CDP bridge; default on) .
- Upstream watch digest shows the AionUi / AionCore release being scanned .

### Changed

- Pin `aioncoreVersion` → `v0.1.60-findesk-core.1`.
- Keep `finclawVersion` at `v0.11.6` and `finsafeVersion` at `v0.9.37`.

### Fixed

- Cron projection writer defaults to `event` (chat history no longer `addJob`).
  Same release train as findesk-core `finclaw-reconcile`.

### Bundled components

- `aioncoreVersion`: `v0.1.60-findesk-core.1`
- `finclawVersion`: `v0.11.6`
- `finsafeVersion`: `v0.9.37`

## [2.1.38] - 2026-08-17

### Added

- Plugin System 2.0: `FinDeskPlugin` / fibers / Settings → Plugins workstation
  deny list .
- Sidecar `injectHostLlm: false` so own-model plugins skip Hub LLM inject .
- Cron projection writer (default still `legacy_remirror`) .

### Changed

- Pin `finclawVersion` → `v0.11.6`.
- Pin `finsafeVersion` → `v0.9.37`.
- Keep `aioncoreVersion` at `v0.1.59-findesk-core.1` (no core rebake this cycle).

### Bundled components

- `aioncoreVersion`: `v0.1.59-findesk-core.1`
- `finclawVersion`: `v0.11.6`
- `finsafeVersion`: `v0.9.37`

## [2.1.37] - 2026-08-12

### Added

- Distro-scoped online update: GitHub Releases / optional generic feed via `release.onlineUpdate`, channel gate, and electron-builder publish overlay.

## [2.1.36] - 2026-08-12

### Changed

- Pin `aioncoreVersion` → `v0.1.59-findesk-core.1` (TS wire bindings from Rust
  types; Windows FinSAFE temp default-off; optional aioncore Sentry adapter;
  Guid/send UX `turn_started_at` clock; Hermes create routing + OpenCode
  persona soft-skip on the desktop host).
- Keep `finclawVersion` at `v0.11.5` and `finsafeVersion` at `v0.9.34`.

### Bundled components

- `aioncoreVersion`: `v0.1.59-findesk-core.1`
- `finclawVersion`: `v0.11.5`
- `finsafeVersion`: `v0.9.34`

## [2.1.35] - 2026-08-11

### Changed

- Pin `finclawVersion` → `v0.11.5` (stream chunk delivery fix; tool-result
  spill head-tail recovery, in-band `read_file` continuation, budget
  hysteresis, MCP `_meta.retention` hints).
- Keep `aioncoreVersion` at `v0.1.58-findesk-core.1` and `finsafeVersion` at
  `v0.9.34` (no core rebake this cycle).

### Bundled components

- `aioncoreVersion`: `v0.1.58-findesk-core.1`
- `finclawVersion`: `v0.11.5`
- `finsafeVersion`: `v0.9.34`

## [2.1.34] - 2026-08-10

### Changed

- Pin `aioncoreVersion` → `v0.1.58-findesk-core.1` (cross-runtime session-search
  MCP endpoint injected into FinClaw / HTTP-capable ACP sessions).
- Pin `finclawVersion` → `v0.11.4` (MCP progress relay + long-tool heartbeats).
- Pin `finsafeVersion` → `v0.9.34` (unified `SandboxViolation` audit records;
  macOS `allow_local_binding` AF_UNIX IPC under restricted egress).

### Bundled components

- `aioncoreVersion`: `v0.1.58-findesk-core.1`
- `finclawVersion`: `v0.11.4`
- `finsafeVersion`: `v0.9.34`

## [2.1.33] - 2026-08-10

### Added

- `host.plugins.capture` : opt-in Screen Recording capture for
  plugins, plus sidecar status `authToken` for runtime bearer auth.
- Optional `headers` on `host.plugins.mcp.upsertHttp` so streamable HTTP MCP
  entries can send `Authorization` (Skill Recorder `/mcp`).
- Project hired Persona Store deployments into FinClaw/Hermes per-instance
  runtime homes at admit time (hard-fail + rollback on projection failure).

## [2.1.32] - 2026-08-09

### Changed

- Pin `finclawVersion` → `v0.11.3` (layered tool display / `--details`, MCP
  invocation-policy reconnect hardening).
- Pin `aioncoreVersion` → `v0.1.57-findesk-core.1` (Layer-1 FinClaw display +
  `tool_progress` ingest, ACP activity text on tool-call events, vault-first
  `knowledge_ask` fix, Hermes SOUL fail-closed).

## [2.1.31] - 2026-08-06

### Fixed

- Pin `finclawVersion` → `v0.11.2` (tool-result truncation + Majordomo thrash class).
- Unset bare shell `LLM_*` when spawning FinClaw for Peer Share and plugin
  sidecars so Hub `FINCLAW_LLM_*` wins (`set_env_if_unset` hygiene).
- Pin `aioncoreVersion` → `v0.1.55-findesk-core.1` (same bare-`LLM_*` strip on
  conversation FinClaw serve).

## [2.1.30] - 2026-08-06

### Added

- Security Center & network governance : settings UI for egress
  posture (open / controlled / locked), allowlist editing, deny toasts with
  allow-once, audit panel, permission-health recheck, and distribution network
  floor support.

### Changed

- Pin `aioncoreVersion` → `v0.1.54-findesk-core.1` (Security Center APIs +
  spawn-time network policy / egress audit wiring).
- Pin `finsafeVersion` → `v0.9.33` (`FINSAFE_PROXY_AUDIT_LOG` /
  `FINSAFE_PROXY_ALLOWLIST_FILE` passthrough for run/self-confine).

## [2.1.29] - 2026-08-05

### Fixed

- Plugin sidecar `ensure()` no longer deadlocks when Hub LLM auth refreshes
  mid-start (nested `refreshRunningPluginSidecars` → `ensure`). Deferred
  `reensureAfter` re-runs once with the post-Hub `FINCLAW_LLM_*` fingerprint so
  Knowledge Vault / casst stops hanging on "Vault service: …" and does not
  stay on no-credentials after login.
- After a successful Hub LLM provider sync, running plugin sidecars are
  refreshed (same path as access-token refresh).

## [2.1.28] - 2026-08-05

### Changed

- Pin `finclawVersion` → `v0.11.1` and `finsafeVersion` → `v0.9.31` (baked into
  the SDK tarball). Same desktop feature set as 2.1.27 otherwise.

## [2.1.27] - 2026-08-05

### Added

- Distribution-configured ChatKit / FinSkills hub URLs : optional
  `integrations` on `pack/tenant.json`, materialize into brand, seed-once into
  Settings, optional `hubUrlsLocked` for org-managed read-only hubs. Distro
  template docs: `docs/hub-urls.md`.
- Peer Share **Path H**: direct peer chat without local relay LLM, streaming UI,
  Guid Peers picker contributions, progress/probe/reconnect contracts
  .

### Fixed

- Peer Share / plugin sidecar LLM env reads `findesk.defaultModel` (and legacy
  `aionrs.defaultModel`) so serve no longer comes up with empty credentials
  after default-model key migration.
- Plugin sidecars stay `ready=false` when LLM resolution fails even if HTTP
  health passes (`llmError` separate from spawn errors).
- Sidecar `ensure()` no longer coalesces onto an in-flight start — Hub LLM
  token sync while the first spawn is in `waitUntilReady` re-evaluates
  `FINCLAW_LLM_*` instead of leaving casst answering empty.
- After a successful Hub LLM access-token sync, running plugin sidecars are
  refreshed so they stop calling Hub with a stale JWT.
- Plugin sidecar prepare re-runs when `versionPin` changes or when
  `localArtifact` is newer than `prepare-manifest.json` (stale SDK cache).

### Changed

- Distribution template (`template/` / `docs/private-plugins.md` +
  `dist-private-plugin` skill): documents `host.plugins.*` and
  `findesk.sidecars[]` so white-label distros can ship privileged plugins
  (storage / files / sidecars / MCP) without reverse-engineering FDE.

## [2.1.26] - 2026-08-05

### Fixed

- Bake public `finsafe` + `finclaw` pins into the desktop SDK tarball for every
  packaged triple. FinSAFE-enabled distributions no longer start without
  `AIONCORE_FINSAFE_BIN` / `AIONCORE_FINCLAW_BIN` on a clean pin (same
  `aioncoreVersion` as 2.1.25).

## [2.1.25] - 2026-08-05

### Fixed

- Renderer start failure from an invalid JSX comment between props on Guid
  (`AgentPillBar` / create-agent runtime refresh). Same `aioncoreVersion` as
  2.1.24 (`v0.1.53-findesk-core.1`).

## [2.1.24] - 2026-08-05

### Changed

- Pin `aioncoreVersion` → `v0.1.53-findesk-core.1`:
  - Sync session MCP servers into FinClaw conversation profiles and
    `runtime_home` config before serve (so vault / Guid-attached tools stay
    available across resume).
  - Self-heal stale ACP session ids on the prompt path after agent
    restart/eviction.
  - Release workflow skips GitHub Release publish when no build artifacts
    uploaded.

## [2.1.23] - 2026-08-05

### Added

- Generic plugin sidecars and plugin platform privileges ; remove
  first-party Knowledge Vault plugin.
- Agent-control delete/provision APIs and My Agents management UX.
- Cron platform phase 1 (desktop), Peer Share inbound env fix, and incremental
  build source-hash fix.

### Changed

- Same `aioncoreVersion` pin as 2.1.22 (`v0.1.52-findesk-core.1`). Pending
  findesk-core branch merges are **not** included in this SDK release.

## [2.1.22] - 2026-08-03

### Changed

- Pin `aioncoreVersion` → `v0.1.52-findesk-core.1` (extension ACP catalog env
  stored as `AgentEnvEntry` sequence so declared env is no longer dropped;
  config-driven runtime allowlist via `AIONCORE_RUNTIME_POLICY_FILE` /
  `runtime-policy.json`).

### Added

- Guid runtime picker: distribution `extraAllowedProviders` from the same
  `runtime-policy.json` as backend admission (shared path resolution with
  unpackaged Electron fallback).
- My Agents / create-modal visual polish: portraits,
  featured-tile imagery, human subtitles, token-based hover/scrim; tenant-pack
  `brand.agentVisuals` → `__FINDESK_BRAND__` with `resolveAgentVisual`
  precedence; Agent Store `iconAsset` enrichment via host `listPersonas`.

## [2.1.21] - 2026-08-01

### Changed

- Pin `aioncoreVersion` → `v0.1.51-findesk-core.1` (OpenCode sandbox FS allowlist,
  Hub/BYOK model wiring, Windows FinSAFE empty deny_read / narrow policy paths,
  DingTalk delivery hardening, FinClaw channel assistant regression alignment).

### Added

- Distribution template: daily **findesk-std upstream watch** workflow +
  `scripts/watch-findesk-std.sh` — opens `upstream:findesk-std` issues when the
  lock pin lags the latest public SDK (no auto bump).
- Maintainer train: `scripts/stack/detect-core-drift.sh` + `core-drift-watch.yml`
  (see the core SDK release train checklist in FinDesk maintainer documentation).

## [2.1.20] - 2026-08-01

### Fixed

- White-label `prepareAioncore`: reuse SDK-baked binaries even when an empty
  `managed-resources/` leftover is present; avoid wiping the bake and hitting
  private findesk-core release download URLs that 404 without `GH_TOKEN`.
- Private release download fallback now tries the GitHub Releases API
  (`Accept: application/octet-stream`) after `gh`, with clearer auth errors.
- White-label missing-binary errors point at SDK cache / `FINDESK_PLATFORM`
  instead of implying a public GitHub download.

### Changed

- Pin `aioncoreVersion` → `v0.1.50-findesk-core.1`.
- Pin `finclawVersion` → `v0.10.7`.
- Pin `finsafeVersion` → `v0.9.29` (Windows AppContainer warm-launch ACL/ProjFS
  fast paths).

### Desktop (included since 2.1.19)

- Runtime install reliability, Hub model display name, Windows FinSAFE empty
  deny_read RT mode, Models picker for weak ACP / Hermes, cloud subagent wake
  via AG-UI, FinSAFE session posture settings, and related desktop fixes.

## [2.1.19] - 2026-07-24

### Changed

- Pin `aioncoreVersion` → `v0.1.49-findesk-core.1` (wave 7/8 stack: aionrs 0.2.6,
  ACP/bootstrap ports).
- Pin `finclawVersion` → `v0.10.4`.
- Pin `finsafeVersion` → `v0.9.27`.

## [2.1.18] - 2026-07-21

### Fixed

- White-label packaging: merge brand electron-builder overlay into the base
  config so `extraResources` (aioncore / finclaw / finsafe) are not dropped.
- White-label runtime: tenant-scoped Electron `userData` / `package.json`
  identity (`productName` / `appId`) so installs no longer nest under FinDesk.

### Changed

- Pin `finclawVersion` → `v0.10.2`.
- Pin `finsafeVersion` → `v0.9.20`.

## [2.1.17] - 2026-07-21

### Changed

- Pin `aioncoreVersion` → `v0.1.43-findesk-core.7` (complete `findesk-services`
  assets including **findesk-meeting** on all release matrix triples).
- Pack bakes `aioncore` + `findesk-services` for `darwin-arm64`, `darwin-x64`,
  `linux-x64`, and `win32-x64` so white-label customers do not need private registry
  tokens at `dist` time for those platforms.

## [2.1.16] - 2026-07-21

### Changed

- SDK tarball now **bakes** `aioncore` + complete `findesk-services`
  (compliance, trade, **meeting**) under `resources/bundled-*` for common
  desktop triples so white-label `dist` does not need private platform registry access.
- Re-publish of `findesk-desktop-sdk-2.1.16` assets (integrity digest changes —
  update `findesk.lock.json`).

### Added

- First public `findesk-desktop-sdk-2.1.16` release assets on `finogeeks/findesk-std`.
- Lock snippet + integrity for online pin from white-label distribution repos.
