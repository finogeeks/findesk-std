# findesk-std

**English** | [中文](./README.zh-CN.md)

Public **FinDesk desktop packaging SDK** artifacts for white-label **distribution repositories**.

This repository holds **GitHub Release assets**, a **distribution-repo template**, and short
operator notes. It does **not** contain FinDesk application source.

| | |
| --- | --- |
| **Private product source** | FinDesk platform (not published here) |
| **Public SDK intake** | **This repo** — `finogeeks/findesk-std` |

## Create a distribution repo

Scaffold from the published template (no FinDesk monorepo required):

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

Then:

1. Pin the desktop SDK from a **Release** `.lock.snippet.json` into `findesk.lock.json`
   (URL + `sha256-…` — not a floating git branch). See below.
2. Replace `pack/assets/` (logo; prefer dedicated installer icons for shipping).
3. Review `pack/tenant.json`: `release.version`, hubs, `policy.computerUse`, trust zones.
4. Review `pack/finsafe/windows-security.yaml` (product `security_domain_id`, never
   `findesk.shared` / `finsafe.shared`).
5. Run:

```bash
bun run doctor
bun run materialize
bun run start
```

Before shipping an installer: bump `release.version` (= root `package.json` `version`),
set a production `signingProfile`, and configure online update if needed
([update-feed](./template/docs/update-feed.md)).

| Checklist | Doc |
| --- | --- |
| SDK pin | [getting-started](./template/docs/getting-started.md) · [lock-examples](./template/docs/lock-examples.md) |
| Windows FinSAFE + packaging | [packaging](./template/docs/packaging.md) |
| Hub URLs | [hub-urls](./template/docs/hub-urls.md) |
| Online update | [update-feed](./template/docs/update-feed.md) |
| Private plugins / agent MCP | [plugin-tools](./template/docs/plugin-tools.md) |

Template docs live under [`template/docs/`](./template/docs/)
([中文](./template/docs/README.zh-CN.md)), including hub URLs,
[`telemetry`](./template/docs/telemetry.md) (Sentry / OTLP pack config),
[`plugin-system`](./template/docs/plugin-system.md) (L1/L2/L3 + runtime 2.0),
[`plugin-developer-guide`](./template/docs/plugin-developer-guide.md)
(scaffold → MCP → doctor), and
[`plugin-tools`](./template/docs/plugin-tools.md) (plugin MCP for Guid:
`ctx.tools` declare vs `agentSeed` attach), and
[`update-feed`](./template/docs/update-feed.md) (online update origin + publish
adapters).
Agent skills after scaffold: `dist-packaging`, `dist-private-plugin` (see
`template/AGENTS.md`).

This repo (`findesk-std`) is the **SDK + template intake**, not a sample white-label
product. Product samples (brand, private plugins, agent seeds) live in separate
distribution repositories.

FinDesk engineers with a private checkout can use the equivalent:

`bun run findesk new-distribution-repo …` (same template + `init-identity.sh`).

## What you get (Releases)

Each [GitHub Release](https://github.com/finogeeks/findesk-std/releases) tagged `v<semver>` typically includes:

| Asset | Purpose |
| ----- | ------- |
| `findesk-desktop-sdk-<semver>.tar.gz` | Relocatable packaging SDK (Electron app sources, first-party plugins/shells, `findesk` CLI, packaging scripts) |
| `findesk-desktop-sdk-<semver>.sha256` | Digest file (`<hex>  <filename>`) |
| `findesk-desktop-sdk-<semver>.lock.snippet.json` | Fields to copy into a distribution repo’s `findesk.lock.json` |
| `findesk-desktop-sdk-<semver>.manifest.json` | Build metadata (git SHA and bundled component versions) |
| `SHA256SUMS` | Release-wide checksums |

The FinDesk core runtime for published desktop triples is **baked into the SDK**
(see the release manifest). Remaining prepare-time fetches are handled by the SDK
tooling — you do not need separate product checkouts.

## Pin from a distribution repo (online)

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

Copy `integrity` from the matching `.lock.snippet.json` or `.sha256` asset (prefix with `sha256-`).

## Online update

A distribution repo can publish an update feed that installed FinDesk apps check, so a user can download a newer build. GitHub Releases is one place to host that feed. The same publish path also supports S3-compatible object storage (including Aliyun OSS), rsync, a local or mounted directory, and an external pipeline you run yourself.

Configure this in `pack/tenant.json`:

- `release.channel`: `stable` or `beta` enables the updater. `internal` or `none` disables it.
- `release.onlineUpdate`: where the installed app reads the feed.
  - `githubRepo`: a public `owner/repo` for GitHub Releases.
  - `feedUrl`: a generic HTTPS origin. When both are set, `feedUrl` wins.
- `release.publish.adapter`: where publish uploads the feed. One of `github`, `s3`, `rsync`, `file`, or `external`.

Object-storage example:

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

Do not put credentials in the pack. Use environment variables only: `GH_TOKEN` for `github`; `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, and optional `AWS_SESSION_TOKEN` for `s3`; `RSYNC_SSH_KEY` or ssh-agent for `rsync`. `file` needs no credentials. `external` skips the upload so your own pipeline can do it.

Scaffolding can write this block. `--update-origin` is `github`, `generic`, `external`, or `none`. With `generic`, set `--publish-adapter` to `s3`, `rsync`, or `file`.

After `bun run dist`, publish the feed from the distribution repo root:

```bash
bun run publish:online-update -- --out-dir "$FINDESK_PLATFORM/out" --dry-run
bun run publish:online-update -- --out-dir "$FINDESK_PLATFORM/out"
```

`findesk.lock.json` must pin findesk-std 2.1.41 or newer to publish through these adapters. Feed layout, the channel file each platform downloads, and the smoke check are in [update-feed](./template/docs/update-feed.md).

## Offline / air-gapped

Download the same `.tar.gz` once, place it under `artifacts/` in the distribution repo, and pin a
**relative** path instead of the HTTPS URL. Integrity must still match.

## License / access

Release archives are published for FinDesk white-label partners and operators. Product source and
commercial terms remain with FinoGeeks / your distribution agreement — this repo is an **artifact
channel**, not an open-source monorepo mirror.