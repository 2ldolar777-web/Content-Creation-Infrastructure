#!/usr/bin/env bash
# 04_clean_audio_deepfilter.sh — إزالة الضوضاء من الصوت.
# الاستخدام:  bash 04_clean_audio_deepfilter.sh [audio/raw.wav] [audio/clean.wav]
# محتاج: DeepFilterNet (نسخة deep-filter الجاهزة أو pip install deepfilternet)
set -euo pipefail

IN="${1:-audio/raw.wav}"
OUT="${2:-audio/clean.wav}"
[ -f "$IN" ] || { echo "مش لاقي $IN"; exit 1; }
mkdir -p "$(dirname "$OUT")"

if command -v deep-filter >/dev/null 2>&1; then
  deep-filter "$IN" -o "$(dirname "$OUT")"
  # deep-filter بيسمّي الملف بنفس الاسم + _DeepFilterNet3
  CAND="$(dirname "$OUT")/$(basename "${IN%.*}")_DeepFilterNet3.wav"
  [ -f "$CAND" ] && mv "$CAND" "$OUT"
else
  echo "deep-filter مش متثبّت — بنكمل بالصوت الأصلي ونعمل تطبيع بس."
  cp "$IN" "$OUT"
fi

# تطبيع الصوت لمستوى ثابت (مهم قبل المونتاج)
ffmpeg -hide_banner -loglevel error -y -i "$OUT" -af loudnorm=I=-16:TP=-1.5:LRA=11 "$OUT.tmp.wav"
mv "$OUT.tmp.wav" "$OUT"
echo "تم: $OUT"
