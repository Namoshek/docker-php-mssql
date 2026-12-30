#!/usr/bin/env bash
set -uo pipefail

# Compares the amd64 layer-digest prefix of each published namoshek/php-mssql
# image with the current upstream library/php image. A mismatch (or a fetch
# failure) marks the upstream base tag as changed, failing open to a rebuild.
#
# Usage: check-upstream-layers.sh [schedule|other]
# Outputs: changed=<JSON array of upstream base tags>

EVENT="${1:-schedule}"

ALL_BASES=(
  "8.1-cli-bookworm"
  "8.1-cli-alpine"
  "8.1-fpm-bookworm"
  "8.1-fpm-alpine"
  "8.2-cli-bookworm"
  "8.2-cli-alpine"
  "8.2-fpm-bookworm"
  "8.2-fpm-alpine"
  "8.3-cli-bookworm"
  "8.3-cli-alpine"
  "8.3-fpm-bookworm"
  "8.3-fpm-alpine"
  "8.4-cli-bookworm"
  "8.4-cli-alpine"
  "8.4-fpm-bookworm"
  "8.4-fpm-alpine"
)

# Alpine bases that have a Swoole variant derived from the published
# php-mssql image (rather than directly from upstream php).
SWOOLE_BASES=(
  "8.1-cli-alpine"
  "8.1-fpm-alpine"
  "8.2-cli-alpine"
  "8.2-fpm-alpine"
  "8.3-cli-alpine"
  "8.3-fpm-alpine"
  "8.4-cli-alpine"
  "8.4-fpm-alpine"
)

if [ "$EVENT" != "schedule" ]; then
  printf 'changed=%s\n' "$(printf '%s\n' "${ALL_BASES[@]}" | jq -R . | jq -s -c .)" >> "$GITHUB_OUTPUT"
  printf 'swoole_changed=%s\n' "$(printf '%s\n' "${SWOOLE_BASES[@]/%/-swoole}" | jq -R . | jq -s -c .)" >> "$GITHUB_OUTPUT"
  exit 0
fi

fetch_layers() {
  local repo="$1" ref="$2"
  local token manifest digest

  token=$(curl -fsSL --connect-timeout 10 --max-time 30 --retry 2 --retry-delay 2 "https://auth.docker.io/token?service=registry.docker.io&scope=repository:${repo}:pull" | jq -r 'if (.token | type) == "string" and (.token | length) > 0 then .token else "" end') || return 1
  [ -n "$token" ] || return 1

  manifest=$(curl -fsSL --connect-timeout 10 --max-time 30 --retry 2 --retry-delay 2 \
    -H "Authorization: Bearer $token" \
    -H "Accept: application/vnd.oci.image.index.v1+json, application/vnd.oci.image.manifest.v1+json, application/vnd.docker.distribution.manifest.list.v2+json, application/vnd.docker.distribution.manifest.v2+json" \
    "https://registry-1.docker.io/v2/${repo}/manifests/${ref}") || return 1

  if printf '%s' "$manifest" | jq -e '.manifests' >/dev/null 2>&1; then
    digest=$(printf '%s' "$manifest" | jq -r '.manifests[] | select(.platform.architecture == "amd64" and .platform.os == "linux") | .digest' | head -n 1)
    [ -n "$digest" ] || return 1
    manifest=$(curl -fsSL --connect-timeout 10 --max-time 30 --retry 2 --retry-delay 2 \
      -H "Authorization: Bearer $token" \
      -H "Accept: application/vnd.oci.image.manifest.v1+json" \
      "https://registry-1.docker.io/v2/${repo}/manifests/${digest}") || return 1
  fi

  layers_json=$(printf '%s' "$manifest" | jq -c 'if (.layers | type) == "array" and (.layers | length) > 0 and all(.layers[]; (.digest | type) == "string" and (.digest | test("^sha256:[0-9a-f]{64}$"))) then [.layers[] | .digest] else empty end')
  [ -n "$layers_json" ] || return 1
  printf '%s' "$layers_json"
}

changed=()
swoole_changed=()

for base in "${ALL_BASES[@]}"; do
  # Published tag differs from the upstream base tag only for Debian
  # (bookworm) variants: 8.4-cli-bookworm -> 8.4-cli.
  published="${base%-bookworm}"

  upstream_layers=""
  published_layers=""

  if upstream_layers=$(fetch_layers "library/php" "$base") && published_layers=$(fetch_layers "namoshek/php-mssql" "$published"); then
    if [ "$(jq -n --argjson upstream "$upstream_layers" --argjson published "$published_layers" '
      if ($published | length) >= ($upstream | length)
         and ($published[0:($upstream | length)] == $upstream) then false else true end')" = "true" ]; then
      changed+=("$base")
    fi
  else
    # Fail open: a fetch/parse problem should rebuild, not skip.
    changed+=("$base")
  fi
done

if [ "${#changed[@]}" -eq 0 ]; then
  changed_json='[]'
else
  changed_json=$(printf '%s\n' "${changed[@]}" | jq -R . | jq -s -c .)
fi
printf 'changed=%s\n' "$changed_json" >> "$GITHUB_OUTPUT"

# Swoole images are derived from the published php-mssql base, so check
# whether their layer prefix still matches the current published base.
# This retries a Swoole build that failed after its base succeeded, and
# catches out-of-band base rebuilds.
for base in "${SWOOLE_BASES[@]}"; do
  swoole_tag="${base}-swoole"
  base_layers=""
  swoole_layers=""

  if base_layers=$(fetch_layers "namoshek/php-mssql" "$base") && swoole_layers=$(fetch_layers "namoshek/php-mssql" "$swoole_tag"); then
    if [ "$(jq -n --argjson base "$base_layers" --argjson swoole "$swoole_layers" '
      if ($swoole | length) >= ($base | length)
         and ($swoole[0:($base | length)] == $base) then false else true end')" = "true" ]; then
      swoole_changed+=("$swoole_tag")
    fi
  else
    swoole_changed+=("$swoole_tag")
  fi
done

if [ "${#swoole_changed[@]}" -eq 0 ]; then
  swoole_changed_json='[]'
else
  swoole_changed_json=$(printf '%s\n' "${swoole_changed[@]}" | jq -R . | jq -s -c .)
fi
printf 'swoole_changed=%s\n' "$swoole_changed_json" >> "$GITHUB_OUTPUT"
