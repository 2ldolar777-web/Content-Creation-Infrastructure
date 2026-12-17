#!/usr/bin/env bash
# tts.sh — تحويل نص لصوت (TTS) محليًا: piper أولًا، ولو مش موجود espeak-ng.
#
# الاستخدام:
#   bash tts.sh <ملف النص> [ملف الصوت]
#   bash tts.sh script.txt audio/voice.wav
#   cat script.txt | bash tts.sh - audio/voice.wav
#
# محتاج: piper (piper1-gpl) + موديل .onnx، أو espeak-ng كبديل.
#   pip install piper-tts      # piper
#   sudo apt install espeak-ng # بديل خفيف
#
# مفيش أي مفتاح API ولا خدمة مدفوعة — كله على الجهاز.
set -euo pipefail

usage() {
  cat <<'HELP'
tts.sh — تحويل نص لصوت على الجهاز

الاستخدام:
  bash tts.sh <ملف النص> [ملف الصوت]

الوسائط:
  <ملف النص>       ملف UTF-8 فيه النص، أو - لقراءة النص من stdin
  [ملف الصوت]      افتراضي: audio/tts.wav

متغيّرات البيئة:
  PIPER_MODEL      مسار موديل piper (افتراضي: models/ar.onnx)
  ESPEAK_VOICE     صوت espeak-ng (افتراضي: ar)
  SPEED            سرعة espeak-ng بالكلمة/دقيقة (افتراضي: 150)

الترتيب:
  1) piper لو موجود ومعاه موديل — أحسن جودة.
  2) espeak-ng لو piper مش موجود — صوت آلي بس شغال على طول.
  3) لو الاتنين مش موجودين: رسالة فيها أمر التثبيت، وبس.

أمثلة:
  bash tts.sh script.txt
  PIPER_MODEL=models/en_US-amy.onnx bash tts.sh script.txt audio/en.wav
  echo "نص تجريبي" | bash tts.sh - /tmp/test.wav
HELP
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  usage
  exit 0
fi

IN="${1:-}"
OUT="${2:-audio/tts.wav}"
PIPER_MODEL="${PIPER_MODEL:-models/ar.onnx}"
ESPEAK_VOICE="${ESPEAK_VOICE:-ar}"
SPEED="${SPEED:-150}"

if [ -z "$IN" ]; then
  echo "خطأ: لازم تمرّر ملف نص. شغّل: bash tts.sh --help" >&2
  exit 2
fi

if [ "$IN" != "-" ] && [ ! -f "$IN" ]; then
  echo "مش لاقي ملف النص: $IN" >&2
  exit 1
fi

if [ "$IN" != "-" ] && [ ! -s "$IN" ]; then
  echo "ملف النص فاضي: $IN" >&2
  exit 1
fi

mkdir -p "$(dirname "$OUT")"

piper_bin=""
if command -v piper >/dev/null 2>&1; then
  piper_bin="piper"
elif python3 -c "import piper" >/dev/null 2>&1; then
  piper_bin="python3 -m piper"
fi

if [ -n "$piper_bin" ] && [ -f "$PIPER_MODEL" ]; then
  echo "بستخدم piper بموديل: $PIPER_MODEL"
  if [ "$IN" = "-" ]; then
    # shellcheck disable=SC2086
    $piper_bin -m "$PIPER_MODEL" -f "$OUT"
  else
    # shellcheck disable=SC2086
    $piper_bin -m "$PIPER_MODEL" -f "$OUT" < "$IN"
  fi
elif [ -n "$piper_bin" ] && [ ! -f "$PIPER_MODEL" ]; then
  echo "piper موجود بس الموديل مش لاقي: $PIPER_MODEL" >&2
  echo "نزّل موديل عربي/إنجليزي وحطه في models/ أو حدّد PIPER_MODEL=..." >&2
fi

if [ -s "$OUT" ]; then
  echo "تم (piper): $OUT"
  exit 0
fi

if command -v espeak-ng >/dev/null 2>&1; then
  echo "بستخدم espeak-ng (صوت ${ESPEAK_VOICE}, سرعة ${SPEED}) — الجودة أقل من piper."
  if [ "$IN" = "-" ]; then
    tmp_txt="$(mktemp)"
    trap 'rm -f "$tmp_txt"' EXIT
    cat > "$tmp_txt"
    espeak-ng -v "$ESPEAK_VOICE" -s "$SPEED" -w "$OUT" -f "$tmp_txt"
  else
    espeak-ng -v "$ESPEAK_VOICE" -s "$SPEED" -w "$OUT" -f "$IN"
  fi
  echo "تم (espeak-ng): $OUT"
  exit 0
fi

cat >&2 <<'ERR'
مفيش أداة TTS على الجهاز. ثبّت واحدة:

  piper (الأحسن):
    pip install piper-tts
    # وبعدها نزّل موديل .onnx في models/ وحدّد: PIPER_MODEL=models/ar.onnx

  espeak-ng (بديل خفيف، صوت آلي):
    sudo apt install espeak-ng

وبعد التثبيت شغّل الأمر تاني.
ERR
exit 1
