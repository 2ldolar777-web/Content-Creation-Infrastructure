#!/usr/bin/env bash
# burn_subtitles.sh — حرق ملف ترجمة SRT على فيديو بـ FFmpeg.
#
# الاستخدام:
#   bash burn_subtitles.sh <فيديو> <ملف srt> [ملف المخرج] [حجم الخط]
#   bash burn_subtitles.sh output/video.mp4 subs/transcript.srt output/final.mp4 22
#
# محتاج: FFmpeg + خط فيه حروف عربي (زي Noto Naskh Arabic أو Amiri).
#   sudo apt install ffmpeg fonts-noto-core
#
# الترجمة بتبقى محروقة جوه الصورة (مش مسار خارجي)، فبتشتغل على أي مشغّل.
# مفيش أي مفتاح API.
set -euo pipefail

usage() {
  cat <<'HELP'
burn_subtitles.sh — حرق SRT على فيديو

الاستخدام:
  bash burn_subtitles.sh <فيديو> <ملف srt> [ملف المخرج] [حجم الخط]

الوسائط:
  <فيديو>          ملف الفيديو المدخل (إلزامي)
  <ملف srt>        ملف الترجمة (إلزامي)
  [ملف المخرج]     افتراضي: output/final.mp4
  [حجم الخط]       افتراضي: 22

متغيّرات البيئة:
  SUB_FONT     اسم الخط (افتراضي: Noto Naskh Arabic)
  SUB_OUTLINE  سمك حدود الحروف (افتراضي: 1)
  SUB_COLOR    لون الخط (افتراضي: &HFFFFFF& أبيض)

محتاج:
  sudo apt install ffmpeg fonts-noto-core     # FFmpeg + خط عربي

أمثلة:
  bash burn_subtitles.sh output/video.mp4 subs/transcript.srt output/final.mp4
  SUB_FONT=Amiri bash burn_subtitles.sh video.mp4 subs/ar.srt final.mp4 28

ملاحظات:
  - لو الخط مش متثبت، الترجمة بتظهر بمربعات — ثبّت الخط أو غيّر SUB_FONT.
  - الفيديو الأصلي مش بيتغيّر: المخرج ملف جديد.
HELP
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  usage
  exit 0
fi

VIDEO_IN="${1:-}"
SRT="${2:-}"
OUT="${3:-output/final.mp4}"
FONT_SIZE="${4:-22}"
SUB_FONT="${SUB_FONT:-Noto Naskh Arabic}"
SUB_OUTLINE="${SUB_OUTLINE:-1}"
SUB_COLOR="${SUB_COLOR:-&HFFFFFF&}"

if [ -z "$VIDEO_IN" ] || [ -z "$SRT" ]; then
  echo "خطأ: لازم تمرّر فيديو وملف srt. شغّل: bash burn_subtitles.sh --help" >&2
  exit 2
fi

if ! command -v ffmpeg >/dev/null 2>&1; then
  cat >&2 <<'ERR'
مش لاقي FFmpeg على الجهاز. ثبّته:

  sudo apt install ffmpeg
  winget install ffmpeg
  brew install ffmpeg

وبعد التثبيت شغّل الأمر تاني.
ERR
  exit 1
fi

[ -f "$VIDEO_IN" ] || { echo "مش لاقي الفيديو: $VIDEO_IN" >&2; exit 1; }
[ -f "$SRT" ] || { echo "مش لاقي الترجمة: $SRT" >&2; exit 1; }

mkdir -p "$(dirname "$OUT")"

VIDEO_ABS="$(cd "$(dirname "$VIDEO_IN")" && pwd)/$(basename "$VIDEO_IN")"
SRT_DIR="$(cd "$(dirname "$SRT")" && pwd)"
SRT_NAME="$(basename "$SRT")"
OUT_ABS="$(cd "$(dirname "$OUT")" && pwd)/$(basename "$OUT")"

# تهريب المسار لجوه فلتر ffmpeg (باك سلاش، نقطتين، علامة تنصيص)
escaped="$(printf '%s' "$SRT_NAME" | sed -e 's/\\/\\\\/g' -e 's/:/\\:/g' -e "s/'/\\\\'/g")"

style="FontName=${SUB_FONT},FontSize=${FONT_SIZE},Outline=${SUB_OUTLINE},PrimaryColour=${SUB_COLOR}"

echo "بحرق الترجمة: $SRT_NAME → $OUT_ABS (خط: $SUB_FONT, حجم: $FONT_SIZE)"

cd "$SRT_DIR"
ffmpeg -hide_banner -loglevel error -y \
  -i "$VIDEO_ABS" \
  -vf "subtitles='${escaped}':force_style='${style}'" \
  -c:v libx264 -preset medium -crf 20 \
  -c:a copy \
  "$OUT_ABS"

echo "تم: $OUT_ABS"
