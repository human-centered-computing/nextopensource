#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
: "${NEXTSTORAGE_CORE_IMAGE:?Set the independently verified SeaweedFS OCI digest}"
if [[ ! "$NEXTSTORAGE_CORE_IMAGE" =~ ^(docker.io/)?chrislusf/seaweedfs@sha256:[0-9a-f]{64}$ && ! "$NEXTSTORAGE_CORE_IMAGE" =~ ^ghcr.io/chrislusf/seaweedfs@sha256:[0-9a-f]{64}$ ]]; then
  echo "Expected a digest for the documented upstream image; no floating tags." >&2
  exit 1
fi
umask 077
work="$(mktemp -d)"
export NEXTSTORAGE_CORE_IAM_FILE="$work/s3.json"
project="nstcore-$(python3 -c 'import secrets; print(secrets.token_hex(6))')"
restored="$project-restore"
compose() { docker compose -f "$here/compose.pilot.yml" -p "$1" "${@:2}"; }
stop() {
  compose "$project" stop >/dev/null 2>&1 || true
  compose "$restored" stop >/dev/null 2>&1 || true
  printf 'Stopped test containers; retained both volumes and backup at %s\n' "$work"
}
trap stop EXIT
python3 - "$work" <<'PY'
import json, pathlib, secrets, sys
d = pathlib.Path(sys.argv[1])
identities = []
for suffix in ("a", "b"):
    bucket = "pilot-" + suffix
    for role in ("", "-bootstrap"):
        key = suffix + role
        access = "pilot" + suffix + secrets.token_hex(8)
        secret = secrets.token_hex(24)
        (d / (key + ".auth")).write_text(access + ":" + secret)
        identities.append({"name": bucket + role,
                           "account": {"id": bucket, "displayName": bucket},
                           "credentials": [{"accessKey": access, "secretKey": secret}],
                           "actions": ["Admin:" + bucket] if role else ["Read:" + bucket, "Write:" + bucket]})
(d / "s3.json").write_text(json.dumps({"identities": identities}))
(d / "fixture.txt").write_text("NextStorage Core: synthetic recovery fixture\n")
PY
# Upstream entrypoint drops privileges to UID 1000. The bind-mounted config
# must be readable by that user; the host work directory remains mode 0700
# and only this one file is mounted read-only into the test container.
chmod 0644 "$NEXTSTORAGE_CORE_IAM_FILE"
signed() {
  local identity="$1" payload_hash n
  shift
  payload_hash="$(python3 -c 'import hashlib; print(hashlib.sha256(b"").hexdigest())')"
  local -a args=("$@")
  for ((n=0;n<${#args[@]};n++)); do
    if [[ "${args[n]}" == --upload-file ]]; then
      payload_hash="$(python3 -c 'import hashlib, pathlib, sys; print(hashlib.sha256(pathlib.Path(sys.argv[1]).read_bytes()).hexdigest())' "${args[n+1]}")"
      break
    fi
  done
  curl -sS --max-time 10 --noproxy '*' --aws-sigv4 'aws:amz:us-east-1:s3' \
    -H "x-amz-content-sha256: $payload_hash" -u "$(cat "$work/$identity.auth")" "$@"
}
wait_for_s3() {
  local p="$1" c=000 addr="" i
  for ((i=0;i<90;i++)); do
    addr="$(compose "$p" port seaweedfs 8333 2>/dev/null || true)"
    if [[ "$addr" =~ ^127\.0\.0\.1:[0-9]+$ ]]; then
      c="$(curl -s -o /dev/null -w '%{http_code}' --max-time 2 --noproxy '*' "http://$addr/" || true)"
      # Readiness is transport availability, not an authorization assertion.
      # The object-level signed/anonymous checks below enforce authorization.
      if [[ "$c" =~ ^[24][0-9][0-9]$ ]]; then
        printf 'S3 HTTP ready (status %s)\n' "$c" >&2
        printf %s "$addr"; return
      fi
    fi
    sleep 1
  done
  printf 'S3 readiness timed out (last HTTP status %s)\n' "$c" >&2
  compose "$p" ps -a >&2 || true
  return 1
}
compose "$project" up -d
addr="$(wait_for_s3 "$project")"
# Explicit owners create their own buckets before scoped application credentials write.
for tenant in a b; do
  signed "$tenant-bootstrap" --fail -X PUT "http://$addr/pilot-$tenant" >/dev/null
done
object="http://$addr/pilot-a/fixture.txt"
upload_status="$(signed a --upload-file "$work/fixture.txt" -o "$work/upload-response.xml" -w '%{http_code}' "$object")"
if [[ "$upload_status" != 200 ]]; then
  printf 'Authenticated upload returned HTTP %s\n' "$upload_status" >&2
  python3 - "$work/upload-response.xml" <<'PY'
import sys, xml.etree.ElementTree as ET
try:
    code = ET.parse(sys.argv[1]).getroot().findtext("Code")
    print("S3 error code:", code)
except ET.ParseError:
    print("S3 returned no parseable error code")
PY
  exit 1
fi
signed a --fail -o "$work/download.txt" "$object"
cmp "$work/fixture.txt" "$work/download.txt"
test "$(signed b -o /dev/null -w '%{http_code}' "$object")" = 403
test "$(curl -sS --noproxy '*' -o /dev/null -w '%{http_code}' "$object")" = 403
compose "$project" stop
cid="$(compose "$project" ps -aq seaweedfs)"
docker run --rm --network none --volumes-from "$cid:ro" --entrypoint tar "$NEXTSTORAGE_CORE_IMAGE" -C /data -cf - . >"$work/pilot-backup.tar"
test -s "$work/pilot-backup.tar"
compose "$restored" create seaweedfs
rid="$(compose "$restored" ps -aq seaweedfs)"
docker run --rm -i --network none --volumes-from "$rid" --entrypoint tar "$NEXTSTORAGE_CORE_IMAGE" -C /data -xf - <"$work/pilot-backup.tar"
compose "$restored" up -d
addr="$(wait_for_s3 "$restored")"
signed a --fail -o "$work/restored.txt" "http://$addr/pilot-a/fixture.txt"
cmp "$work/fixture.txt" "$work/restored.txt"
test "$(signed b -o /dev/null -w '%{http_code}' "http://$addr/pilot-a/fixture.txt")" = 403
echo "PASS: scoped write/read, anonymous and cross-bucket denial, separate-volume restore."
