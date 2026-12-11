#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=lib.sh
source "$(cd "$(dirname "$0")" && pwd)/lib.sh"
# shellcheck source=finsafe-candidate.sh
source "$(cd "$(dirname "$0")" && pwd)/finsafe-candidate.sh"
export_white_label_finsafe_candidate "$ROOT"
cd "$PLATFORM"
bun run findesk materialize "$DIST_ID" --catalog "$ROOT"
exec bun run findesk start "$DIST_ID" --catalog "$ROOT" "$@"
