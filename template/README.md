# {{REPO_NAME}}

White-label FinDesk distribution for **{{PRODUCT_NAME}}**.

You do **not** need FinDesk or findesk-core source trees. Pin a published
`findesk-desktop-sdk` artifact, develop brand + private plugins here, then
`start` / `dist`.

## Quick start

If this tree came from `npx degit finogeeks/findesk-std/template` and you have not
set identity yet:

```bash
bash scripts/init-identity.sh \
  --tenant-id <id> --distribution-id <id> --config-home <slug> \
  --app-id <reverse.dns> --product-name "<name>"
```

Then:

1. Pin the desktop SDK in `findesk.lock.json` (see [docs/getting-started.md](docs/getting-started.md) and [docs/lock-examples.md](docs/lock-examples.md)). Prefer the Release `.lock.snippet.json` (not a git branch URL).
2. Replace brand assets under `pack/assets/` (logo/favicon; prefer dedicated `app.icns` / `app.ico` / `app.png` for shipping).
3. Review `pack/tenant.json`: hubs, `release.version`, `policy.computerUse`, trust zones.
4. Review `pack/finsafe/windows-security.yaml` (`security_domain_id` must be this product’s domain).
5. Run:

```bash
bun run doctor
bun run materialize
bun run start
bun run dist -- --mac --arm64          # full installer (or --pack-only for smoke)
```

Before a **shipping** installer: bump `release.version` (and root `package.json` `version` to the same semver), set a real `signingProfile`, and configure online update if needed ([docs/update-feed.md](docs/update-feed.md)).

## Ship checklist

| Step | Where |
| ---- | ----- |
| SDK pin + integrity | `findesk.lock.json` ← findesk-std Release snippet |
| Brand + icons | `pack/assets/`, `pack/tenant.json` → `brand` |
| Windows FinSAFE domain | `pack/finsafe/windows-security.yaml` |
| Hub URLs (if used) | `pack/tenant.json` → `integrations` — [hub-urls.md](docs/hub-urls.md) |
| Computer use / trust zones | `pack/tenant.json` → `policy` |
| Installer semver | `release.version` = `package.json` `version` |
| Signing | `release.signingProfile` (leave `development` only for local smoke) |
| Online update (optional) | `release.channel` + `onlineUpdate` / `publish` — [update-feed.md](docs/update-feed.md) |
| Private plugins (optional) | `plugins/` + `plugins.enable` / `private` |

## Documentation (this repo)

| Doc | Topic |
| --- | ----- |
| [docs/getting-started.md](docs/getting-started.md) | Lock pin, doctor, first run |
| [docs/packaging.md](docs/packaging.md) | `materialize` / `dist`, FinSAFE, signing, installers |
| [docs/update-feed.md](docs/update-feed.md) | Online update origin + publish adapters |
| [docs/plugin-system.md](docs/plugin-system.md) ([中文](docs/plugin-system.zh-CN.md)) | Plugin layers (L1/L2/L3), runtime 2.0 |
| [docs/plugin-developer-guide.md](docs/plugin-developer-guide.md) ([中文](docs/plugin-developer-guide.zh-CN.md)) | Step-by-step private plugin walkthrough |
| [docs/private-plugins.md](docs/private-plugins.md) | Author private plugins under `plugins/` |
| [docs/plugin-tools.md](docs/plugin-tools.md) | Plugin MCP for Guid: `ctx.tools` declare vs `agentSeed` attach |
| [docs/local-paths.md](docs/local-paths.md) | Where SDK cache, app, and user data land |
| [docs/upstream-sdk.md](docs/upstream-sdk.md) | Daily findesk-std watch → upgrade issues |

## Agent skills (Cursor / Claude)

| Skill | Use when |
| ----- | -------- |
| [`dist-packaging`](.claude/skills/dist-packaging/SKILL.md) | Doctor, materialize, start, package installers |
| [`dist-private-plugin`](.claude/skills/dist-private-plugin/SKILL.md) | Scaffold / wire a private plugin |

See [AGENTS.md](AGENTS.md) for routing.

## Layout

```text
{{REPO_NAME}}/
├── catalog.json
├── findesk.lock.json
├── pack/
│   ├── tenant.json
│   ├── distributions/
│   ├── assets/
│   ├── theme/
│   └── finsafe/windows-security.yaml   # Windows FinSAFE candidate (product domain)
├── plugins/              # optional @findesk-private/* plugins
├── artifacts/            # optional offline SDK tarball
├── scripts/              # doctor / materialize / start / dist / publish-online-update / watch-findesk-std
├── docs/                 # public developer docs
├── .github/workflows/    # findesk-std upstream watch (daily)
└── .claude/skills/       # agent skills (Cursor: .cursor/skills → symlink)
```

Distribution id: `{{DISTRIBUTION_ID}}` · Tenant: `{{TENANT_ID}}` · `configHome`: `~/.{{CONFIG_HOME}}`
