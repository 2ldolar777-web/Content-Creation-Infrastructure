#!/usr/bin/env bash
# 03_tts_piper.sh — يحوّل script.txt لصوت WAV بموديل Piper محلي.
# الاستخدام:  bash 03_tts_piper.sh [script.txt] [models/ar.onnx]
# محتاج: pip install piper-tts  +  ملف موديل صوت (.onnx + .onnx.json)
set -euo pipefail

SCRIPT_FILE="${1:-script.txt}"
MODEL="${2:-models/ar.onnx}"
OUT_DIR="audio"
OUT="$OUT_DIR/raw.wav"

[ -f "$SCRIPT_FILE" ] || { echo "مش لاقي $SCRIPT_FILE"; exit 1; }
[ -f "$MODEL" ] || { echo "مش لاقي الموديل $MODEL — نزّله في مجلد models/ (مش جوه المستودع)"; exit 1; }
mkdir -p "$OUT_DIR"

# بنقرأ الملف سطر سطر ونبعت كل سطر للموديل، بعدين نلزقهم في ملف واحد
TMPDIR_TTS="$(mktemp -d)"
trap 'rm -rf "$TMPDIR_TTS"' EXIT
i=0
while IFS= read -r line; do
  [ -z "${line// }" ] && continue
  i=$((i+1))
  printf '%s' "$line" | piper -m "$MODEL" -f "$TMPDIR_TTS/part_$(printf '%04d' "$i").wav"
done < "$SCRIPT_FILE"

[ "$i" -gt 0 ] || { echo "السكريبت فاضي."; exit 1; }

# دمج المقاطع: ffmpeg concat
LIST="$TMPDIR_TTS/list.txt"
: > "$LIST"
for f in "$TMPDIR_TTS"/part_*.wav; do echo "file '$f'" >> "$LIST"; done
ffmpeg -hide_banner -loglevel error -y -f concat -safe 0 -i "$LIST" -c copy "$OUT"

echo "تم: $OUT  ($(du -h "$OUT" | cut -f1))"
