# Dual-mode platform pin examples (0014 §6)
#
# Offline (air-gap): place the tarball under artifacts/ and use a relative path.
# Online: pin the public findesk-std release URL (same bytes + integrity).
#
# Prefer copying the Release asset `findesk-desktop-sdk-<ver>.lock.snippet.json`
# into `findesk.lock.json`. That snippet may also list baked component tags
# (`findeskCore` / `finclaw` / `finsafe` / `officecli`) for operators — those
# notes are informational; the desktop SDK tarball already contains the binaries.
# Do **not** point `artifact` at a git branch or “latest main” archive URL.

## Offline — findesk.lock.json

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

## Online — findesk.lock.json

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

Copy `integrity` from the matching `.lock.snippet.json` or `.sha256` asset on the release
(prefix hex digests with `sha256-` when needed).
