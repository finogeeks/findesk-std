#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=lib.sh
source "$(cd "$(dirname "$0")" && pwd)/lib.sh"
# shellcheck source=finsafe-candidate.sh
source "$(cd "$(dirname "$0")" && pwd)/finsafe-candidate.sh"
export_white_label_finsafe_candidate "$ROOT"

SECURITY_SRC="$ROOT/pack/finsafe/windows-security.yaml"
SECURITY_DST="$PLATFORM/resources/finsafe/windows-security.yaml"
SECURITY_BACKUP=""
restore_stock_security() {
  if [[ -n "$SECURITY_BACKUP" && -f "$SECURITY_BACKUP" ]]; then
    cp -f "$SECURITY_BACKUP" "$SECURITY_DST"
    rm -f "$SECURITY_BACKUP"
  fi
}
if [[ ! -f "$SECURITY_DST" ]]; then
  echo "error: packaged FinSAFE candidate missing in SDK: $SECURITY_DST" >&2
  echo "  Pin findesk-desktop-sdk ≥ 2.1.26 (bundled finsafe + resources/finsafe)." >&2
  exit 1
fi
SECURITY_BACKUP="$(mktemp)"
cp -f "$SECURITY_DST" "$SECURITY_BACKUP"
cp -f "$SECURITY_SRC" "$SECURITY_DST"
trap restore_stock_security EXIT
echo "==> installer FinSAFE candidate: $(grep -E '^security_domain_id:' "$SECURITY_SRC" | head -1 | awk '{print $2}')"

cd "$PLATFORM"
# Brand descriptor must exist before Vite define (__FINDESK_BRAND__) — same as start.sh.
bun run findesk materialize "$DIST_ID" --catalog "$ROOT"
# Do not exec: the trap must restore the SDK's own candidate after packaging.
bun run dist --distribution "$DIST_ID" "$@"
