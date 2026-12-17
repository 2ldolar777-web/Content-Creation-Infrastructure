#!/usr/bin/env bash
# transcribe.sh — تفريغ صوت لنص محليًا: whisper.cpp أولًا، ولو مش موجود openai-whisper.
#
# الاستخدام:
#   bash transcribe.sh <ملف الصوت> [اللغة] [مجلد الإخراج]
#   bash transcribe.sh audio/clean.wav ar subs
#
# محتاج واحدة من الاتنين:
#   whisper.cpp:  git clone https://github.com/ggml-org/whisper.cpp
#                 (وبعد البناء: WHISPER_BIN=./whisper.cpp/build/bin/whisper-cli و
#                  WHISPER_MODEL=./whisper.cpp/models/ggml-base.bin)
#   openai-whisper:  pip install openai-whisper
#
# مفيش أي مفتاح API — التفريغ على الجهاز.
set -euo pipefail

usage() {
  cat <<'HELP'
transcribe.sh — تفريغ صوت لنص (whisper.cpp أو openai-whisper)

الاستخدام:
  bash transcribe.sh <ملف الصوت> [اللغة] [مجلد الإخراج]

الوسائط:
  <ملف الصوت>      wav/mp3/m4a ... (إلزامي)
  [اللغة]          كود اللغة — افتراضي: ar
  [مجلد الإخراج]   افتراضي: subs

متغيّرات البيئة:
  WHISPER_BIN        مسار whisper-cli من whisper.cpp
                     (افتراضي: ./whisper.cpp/build/bin/whisper-cli)
  WHISPER_MODEL      مسار موديل ggml
                     (افتراضي: ./whisper.cpp/models/ggml-base.bin)
  WHISPER_MODEL_NAME اسم موديل openai-whisper لو استخدمناها (افتراضي: small)

المخرجات:
  <مجلد الإخراج>/transcript.txt و <مجلد الإخراج>/transcript.srt

محتاج:
  whisper.cpp  → https://github.com/ggml-org/whisper.cpp  (بناء محلي، مفيش مفتاح)
  openai-whisper → pip install openai-whisper

مثال:
  bash transcribe.sh audio/clean.wav ar subs
HELP
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  usage
  exit 0
fi

IN="${1:-}"
LANG_CODE="${2:-ar}"
OUT_DIR="${3:-subs}"
WHISPER_BIN="${WHISPER_BIN:-./whisper.cpp/build/bin/whisper-cli}"
WHISPER_MODEL="${WHISPER_MODEL:-./whisper.cpp/models/ggml-base.bin}"
WHISPER_MODEL_NAME="${WHISPER_MODEL_NAME:-small}"
BASE="$OUT_DIR/transcript"

if [ -z "$IN" ]; then
  echo "خطأ: لازم تمرّر ملف صوت. شغّل: bash transcribe.sh --help" >&2
  exit 2
fi

if [ ! -f "$IN" ]; then
  echo "مش لاقي ملف الصوت: $IN" >&2
  exit 1
fi

mkdir -p "$OUT_DIR"

if [ -x "$WHISPER_BIN" ] && [ -f "$WHISPER_MODEL" ]; then
  echo "بفرّغ بـ whisper.cpp: $WHISPER_BIN (موديل: $WHISPER_MODEL)"
  "$WHISPER_BIN" -m "$WHISPER_MODEL" -f "$IN" -l "$LANG_CODE" -osrt -otxt -of "$BASE"
elif command -v whisper >/dev/null 2>&1; then
  echo "whisper-cli مش موجود — بفرّغ بـ openai-whisper (موديل $WHISPER_MODEL_NAME)"
  whisper "$IN" --language "$LANG_CODE" --model "$WHISPER_MODEL_NAME" \
    --output_format all --output_dir "$OUT_DIR" --verbose False
  stem="$(basename "${IN%.*}")"
  [ -f "$OUT_DIR/$stem.srt" ] && mv -f "$OUT_DIR/$stem.srt" "$BASE.srt"
  [ -f "$OUT_DIR/$stem.txt" ] && mv -f "$OUT_DIR/$stem.txt" "$BASE.txt"
else
  cat >&2 <<'ERR'
مفيش أداة تفريغ على الجهاز. اختار واحدة:

  whisper.cpp (سريع على CPU):
    git clone https://github.com/ggml-org/whisper.cpp
    cd whisper.cpp && sh ./models/download-ggml-model.sh base && cmake -B build && cmake --build build -j
    # بعدها: WHISPER_BIN=... WHISPER_MODEL=... bash transcribe.sh audio/clean.wav ar

  openai-whisper (بايثون):
    pip install openai-whisper

وبعد التثبيت شغّل الأمر تاني.
ERR
  exit 1
fi

if [ ! -f "$BASE.txt" ] && [ ! -f "$BASE.srt" ]; then
  echo "التفريغ خلص بس مفيش ملف مخرج في $OUT_DIR — راجع رسايل الأداة فوق." >&2
  exit 1
fi

echo "تم: $BASE.txt و $BASE.srt"
