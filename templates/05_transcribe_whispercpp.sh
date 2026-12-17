#!/usr/bin/env bash
# 05_transcribe_whispercpp.sh — تفريغ الصوت لنص للتحقق من السكريبت.
# الاستخدام:  bash 05_transcribe_whispercpp.sh [audio/clean.wav] [ar]
# محتاج: whisper.cpp مبني + موديل (models/ggml-base.bin)
set -euo pipefail

IN="${1:-audio/clean.wav}"
LANG_CODE="${2:-ar}"
WHISPER_BIN="${WHISPER_BIN:-./whisper.cpp/build/bin/whisper-cli}"
MODEL="${WHISPER_MODEL:-./whisper.cpp/models/ggml-base.bin}"

[ -f "$IN" ] || { echo "مش لاقي $IN"; exit 1; }
[ -x "$WHISPER_BIN" ] || { echo "مش لاقي whisper-cli على $WHISPER_BIN — ابنِ whisper.cpp الأول"; exit 1; }
[ -f "$MODEL" ] || { echo "مش لاقي الموديل $MODEL"; exit 1; }

mkdir -p subs
"$WHISPER_BIN" -m "$MODEL" -f "$IN" -l "$LANG_CODE" -osrt -otxt -of "subs/transcript"
echo "تم: subs/transcript.txt و subs/transcript.srt"
