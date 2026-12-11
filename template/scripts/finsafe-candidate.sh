#!/usr/bin/env bash
# Pin a white-label launch or package to pack/finsafe/windows-security.yaml.
# The file must name this product's domain. Missing file or stock domains
# (findesk.shared / finsafe.shared) are hard failures so startup cannot fall
# through to Findesk's candidate.
export_white_label_finsafe_candidate() {
  local root="$1"
  local src="$root/pack/finsafe/windows-security.yaml"
  local domain=""

  if [[ ! -f "$src" ]]; then
    echo "error: white-label FinSAFE candidate missing: $src" >&2
    echo "  Run bash scripts/init-identity.sh … or copy the scaffold under pack/finsafe/." >&2
    exit 1
  fi

  domain="$(grep -E '^security_domain_id:[[:space:]]+' "$src" | head -1 | awk '{print $2}')"
  if [[ -z "$domain" ]]; then
    echo "error: $src has no security_domain_id" >&2
    exit 1
  fi
  case "$domain" in
    findesk.shared|finsafe.shared|example.shared)
      echo "error: $src must use this product's security_domain_id (got $domain)" >&2
      echo "  init-identity writes <tenantId>.shared; do not leave the scaffold domain." >&2
      exit 1
      ;;
  esac

  export FINDESK_WHITE_LABEL=1
  export FINDESK_DIST_REPO="$root"
  if command -v cygpath >/dev/null 2>&1; then
    export FINSAFE_WINDOWS_CANDIDATE="$(cygpath -w "$src")"
  else
    export FINSAFE_WINDOWS_CANDIDATE="$src"
  fi
  echo "==> FINSAFE_WINDOWS_CANDIDATE=$FINSAFE_WINDOWS_CANDIDATE ($domain)"
}
