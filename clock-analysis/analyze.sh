#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "Usage: $0 /path/to/samsung-clock.apk /path/to/output-directory" >&2
  exit 2
fi

APK="$(realpath "$1")"
OUT="$2"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

: "${APKTOOL_JAR:?Set APKTOOL_JAR to the APKTool jar path}"
: "${JADX_BIN:?Set JADX_BIN to the JADX executable path}"

if [[ ! -f "$APK" ]]; then
  echo "APK does not exist: $APK" >&2
  exit 1
fi
if [[ ! -f "$APKTOOL_JAR" || ! -x "$JADX_BIN" ]]; then
  echo "APKTool jar or JADX executable is missing" >&2
  exit 1
fi

mkdir -p "$OUT"
echo "APK: $APK"
sha256sum "$APK" | tee "$OUT/apk-sha256.txt"
stat --printf='APK size: %s bytes\n' "$APK" | tee "$OUT/apk-size.txt"

echo "==> APKTool: decode manifest, resources and smali"
java -jar "$APKTOOL_JAR" d -f "$APK" -o "$OUT/apktool" >"$OUT/apktool.log" 2>&1

echo "==> JADX: decompile DEX and resources"
set +e
"$JADX_BIN" --deobf --show-bad-code -d "$OUT/jadx" "$APK" >"$OUT/jadx.log" 2>&1
JADX_STATUS=$?
set -e
printf '%s\n' "$JADX_STATUS" > "$OUT/jadx-exit-code.txt"
echo "JADX exit code: $JADX_STATUS (partial output is retained if JADX reports recoverable errors)"

echo "==> Build targeted indexes"
python3 "$SCRIPT_DIR/summarize.py" "$APK" "$OUT"

echo "Analysis output: $OUT"
