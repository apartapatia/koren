#!/usr/bin/env bash
set -euo pipefail

fail() {
  printf '::error::%s\n' "$1" >&2
  exit 1
}

pdf=slides/build/slides.pdf
resources=https://cloud-api.yandex.net/v1/disk/resources

[[ -n ${YANDEX_DISK_TOKEN:-} ]] || fail "Set the YANDEX_DISK_TOKEN repository secret."
[[ -n ${YANDEX_DISK_PATH:-} ]] || fail "Set the YANDEX_DISK_PATH repository variable."
[[ -s "$pdf" ]] || fail "Missing or empty PDF at $pdf."

api_options=(
  --get --silent --show-error
  --header "Authorization: OAuth $YANDEX_DISK_TOKEN"
  --data-urlencode "path=$YANDEX_DISK_PATH"
)

info=$(curl "${api_options[@]}" --fail --max-time 30 --data-urlencode overwrite=true "$resources/upload") ||
  fail "Could not request an upload URL from Yandex Disk."
upload_url=$(jq -er '.href | strings | select(startswith("https://"))' <<< "$info") ||
  fail "Yandex Disk did not return a valid HTTPS upload URL."

status=$(curl -sS --max-time 60 --proto '=https' --globoff --upload-file "$pdf" \
  --output /dev/null --write-out '%{http_code}' -- "$upload_url") ||
  fail "Could not upload the PDF to Yandex Disk."
[[ $status == 201 ]] && exit 0
[[ $status == 202 ]] || fail "Yandex Disk returned HTTP $status during upload."

expected=$(md5sum "$pdf" | cut -d ' ' -f1)
metadata=$(mktemp)
trap 'rm -f "$metadata"' EXIT

for _ in {1..20}; do
  sleep 3
  status=$(curl "${api_options[@]}" --max-time 10 --data-urlencode fields=md5 \
    --output "$metadata" --write-out '%{http_code}' "$resources") ||
    fail "Could not request PDF metadata from Yandex Disk."
  [[ $status == 404 ]] && continue
  [[ $status == 200 ]] || fail "Yandex Disk returned HTTP $status while checking the file."

  actual=$(jq -r '.md5' "$metadata") || fail "Invalid metadata from Yandex Disk."
  [[ $actual == "$expected" ]] && exit 0
done

fail "Timed out waiting for the uploaded PDF on Yandex Disk."
