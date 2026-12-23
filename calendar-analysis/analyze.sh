#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 3 ]]; then
  echo "Usage: $0 /path/to/calendar.apk /path/to/output /path/to/work-directory" >&2
  exit 2
fi

APK="$(realpath "$1")"
OUT="$2"
WORK="$3"

: "\${APKTOOL_JAR:?Set APKTOOL_JAR to the APKTool jar path}"
: "\${JADX_BIN:?Set JADX_BIN to the JADX executable path}"

if [[ ! -f "$APK" ]]; then
  echo "APK does not exist: $APK" >&2
  exit 1
fi
if [[ ! -f "$APKTOOL_JAR" || ! -x "$JADX_BIN" ]]; then
  echo "APKTool jar or JADX executable is missing" >&2
  exit 1
fi

mkdir -p "$OUT" "$WORK"
echo "APK: $APK"
sha256sum "$APK" | tee "$OUT/apk-sha256.txt"
stat --printf='APK size: %s bytes\n' "$APK" | tee "$OUT/apk-size.txt"

echo "==> APKTool: decode manifest, resources and smali"
java -jar "$APKTOOL_JAR" d -f "$APK" -o "$WORK/apktool" >"$OUT/apktool.log" 2>&1

echo "==> JADX: decompile DEX and resources"
set +e
"$JADX_BIN" --deobf --show-bad-code -d "$WORK/jadx" "$APK" >"$OUT/jadx.log" 2>&1
JADX_STATUS=$?
set -e
printf '%s\n' "$JADX_STATUS" > "$OUT/jadx-exit-code.txt"
echo "JADX exit code: $JADX_STATUS (partial output is retained if JADX reports recoverable errors)"

echo "==> Build Calendar live-icon indexes"
python3 "$(dirname -- "$0")/summarize.py" "$APK" "$OUT" "$WORK/apktool" "$WORK/jadx"

echo "Analysis output: $OUT"
