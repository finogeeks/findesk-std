# Getting started

Build and run this distribution **without** FinDesk or findesk-core source.

## Prerequisites

- macOS, Linux, or Windows with **Bun** installed
- A FinDesk **desktop SDK** tarball + `sha256-…` integrity (from FinDesk or
  [finogeeks/findesk-std](https://github.com/finogeeks/findesk-std) Releases)
- Identity files present (`catalog.json`, `pack/tenant.json`, …). After
  `degit finogeeks/findesk-std/template`, run `bash scripts/init-identity.sh …`
  once (see repo README).

You do **not** need a GitHub token for public `finogeeks/findesk-std` assets when
the lock integrity matches. Geeksfino org tokens are for FinDesk maintainers only.

## 1. Pin the SDK

Edit `findesk.lock.json`. Offline and online examples: [lock-examples.md](./lock-examples.md).

```json
{
  "schemaVersion": 1,
  "findesk": {
    "package": "findesk-desktop-sdk",
    "version": "2.1.55",
    "artifact": "artifacts/findesk-desktop-sdk-2.1.55.tar.gz",
    "integrity": "sha256-<64-hex-chars>"
  }
}
```

`artifact` may be a path under this repo, `file://…`, or `https://…` only
(`http://` requires `FINDESK_ALLOW_INSECURE_HTTP=1`).

## 2. Brand the product

1. Replace `pack/assets/logo.png` (and favicon).
2. Optional but recommended for shipping: `assets/app.icns`, `assets/app.ico`, `assets/app.png`
   (or set `brand.assets.macIcon` / `windowsIcon` / `linuxIcon`). When omitted, `materialize`
   synthesizes installer icons from the logo.
3. Edit `pack/tenant.json` (`productName`, `appId`, `configHome`, locale, plugins).
4. **Windows FinSAFE candidate:** `init-identity` writes
   `pack/finsafe/windows-security.yaml` with `security_domain_id: <tenantId>.shared`.
   Review and tighten that file before shipping a Windows installer. Do **not** use
   `findesk.shared` or `finsafe.shared`. See [packaging.md](./packaging.md#windows-finsafe-candidate).
5. **Installer semver:** `init-identity` sets `release.version` to `0.1.0` (same as
   root `package.json` `version`). Before every shipping `dist` / online-update, bump
   both to a higher semver — the installer filename and About page use `release.version`.
6. Set ChatKit / FinSkills hub URLs under `integrations` when you use hubs — see
   [hub-urls.md](./hub-urls.md). Stub leaves `hubUrlsLocked: false` only.
7. Confirm `policy.computerUse` (`optional` / off per product) and whether
   `external-cloud` stays in `allowedTrustZones`.
8. Optional: pin customer Sentry / OTLP under `telemetry` — see
   [telemetry.md](./telemetry.md).
9. Edit `pack/distributions/<id>.json` if the SKU id or shell baseline changes.

`configHome` isolates runtime data (e.g. `~/.acme`). Do not share it across products.

## 3. Validate and run

```bash
bun run doctor        # pack + lock + resolve SDK (extracts tarball once)
bun run materialize   # writes brand into the resolved SDK tree
bun run start         # Electron dev for this distribution
```

Scripts export `FINDESK_DIST_REPO` (this repo) and `FINDESK_WHITE_LABEL=1`, and set
`FINSAFE_WINDOWS_CANDIDATE` to this repo’s `pack/finsafe/windows-security.yaml`
(required for Windows prepare; `start` / `dist` refuse stock domains).

## How versions are pinned (not “latest git”)

| Layer | What you pin | Where |
| --- | --- | --- |
| Distribution repo | **Desktop SDK tarball** URL + `sha256-…` | `findesk.lock.json` → [finogeeks/findesk-std](https://github.com/finogeeks/findesk-std) Releases |
| Inside that SDK | findesk-core / finclaw / finsafe / officecli **release tags** | Baked at SDK publish time (`package.json` `aioncoreVersion`, `finclawVersion`, …) |

You do **not** point the lock at a floating git branch or “latest main” commit URL.
To consume newer Core/Finclaw/FinSAFE, FinDesk publishes a new `findesk-desktop-sdk`
version; then you bump the lock. Offline: put the same tarball under `artifacts/` and
point `artifact` at that path (see [lock-examples.md](./lock-examples.md)).

## Optional env overrides

| Env | Meaning |
| --- | ------- |
| `FINDESK_PLATFORM` | Use an already-extracted SDK directory |
| `FINDESK_PLATFORM_CACHE` | Cache root (default `~/.cache/findesk/platforms`) |
| `FINDESK_ARTIFACT_TOKEN` | Bearer token for **private** HTTPS artifact URLs |
| `FINDESK_DISTRIBUTION_ID` | Override distribution id (default from `catalog.json`) |
| `AIONCORE_PREFER_LOCAL` | Leave `0` / unset for customers |

Next: [hub-urls.md](./hub-urls.md) · [packaging.md](./packaging.md) · [plugin-system.md](./plugin-system.md) · [plugin-developer-guide.md](./plugin-developer-guide.md) · [private-plugins.md](./private-plugins.md) · [plugin-tools.md](./plugin-tools.md).
