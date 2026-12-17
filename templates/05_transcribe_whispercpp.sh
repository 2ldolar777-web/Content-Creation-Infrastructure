#!/usr/bin/env bash
# 05_transcribe_whispercpp.sh — تفريغ الصوت لنص للتحقق من السكريبت.
# الاستخدام:  bash 05_transcribe_whispercpp.sh [audio/clean.wav] [ar]
# محتاج: whisper.cpp مبني + موديل (models/ggml-base.bin)
#        ولو مش مبني: بيستخدم openai-whisper تلقائيًا (pip install openai-whisper)
set -euo pipefail

IN="${1:-audio/clean.wav}"
LANG_CODE="${2:-ar}"
WHISPER_BIN="${WHISPER_BIN:-./whisper.cpp/build/bin/whisper-cli}"
MODEL="${WHISPER_MODEL:-./whisper.cpp/models/ggml-base.bin}"
OUT_BASE="subs/transcript"

[ -f "$IN" ] || { echo "مش لاقي $IN"; exit 1; }
mkdir -p subs

if [ -x "$WHISPER_BIN" ] && [ -f "$MODEL" ]; then
  "$WHISPER_BIN" -m "$MODEL" -f "$IN" -l "$LANG_CODE" -osrt -otxt -of "$OUT_BASE"
elif command -v whisper >/dev/null 2>&1; then
  echo "whisper-cli مش موجود — بنفرّغ بـ openai-whisper (موديل ${WHISPER_MODEL_NAME:-small})"
  whisper "$IN" --language "$LANG_CODE" --model "${WHISPER_MODEL_NAME:-small}" \
    --output_format all --output_dir subs --verbose False
  base="subs/$(basename "${IN%.*}")"
  [ -f "$base.srt" ] && mv -f "$base.srt" "$OUT_BASE.srt"
  [ -f "$base.txt" ] && mv -f "$base.txt" "$OUT_BASE.txt"
else
  echo "محتاج whisper-cli من whisper.cpp (ابنيه وحطه في WHISPER_BIN) أو pip install openai-whisper"
  exit 1
fi

echo "تم: subs/transcript.txt و subs/transcript.srt"
