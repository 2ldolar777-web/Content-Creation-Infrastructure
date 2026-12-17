#!/usr/bin/env bash
# images_to_video.sh — مونتاج: صور + ملف صوت → MP4 بـ FFmpeg.
#
# الاستخدام:
#   bash images_to_video.sh [مجلد الصور] [ملف الصوت] [ملف الفيديو] [ثواني لكل صورة]
#   bash images_to_video.sh images/ audio/clean.wav output/video.mp4 4
#
# محتاج: FFmpeg
#   sudo apt install ffmpeg
#
# الصور بتترتب أبجديًا، وكل صورة بتاخد نفس المدة، والصوت بيتحط عليها.
# مفيش أي مفتاح API ولا أداة مدفوعة.
set -euo pipefail

usage() {
  cat <<'HELP'
images_to_video.sh — صور + صوت → MP4

الاستخدام:
  bash images_to_video.sh [مجلد الصور] [ملف الصوت] [ملف الفيديو] [ثواني لكل صورة]

الوسائط:
  [مجلد الصور]        افتراضي: images
  [ملف الصوت]         افتراضي: audio/clean.wav
  [ملف الفيديو]       افتراضي: output/video.mp4
  [ثواني لكل صورة]    افتراضي: 4

متغيّرات البيئة:
  WIDTH   عرض الفيديو (افتراضي: 1280)
  HEIGHT  طول الفيديو (افتراضي: 720)
  FPS     إطارات في الثانية (افتراضي: 30)
  CRF     جودة الضغط: أقل = أوضح وأكبر (افتراضي: 20)

المدخلات المدعومة: png, jpg, jpeg, webp

محتاج:
  sudo apt install ffmpeg

أمثلة:
  bash images_to_video.sh
  WIDTH=1920 HEIGHT=1080 bash images_to_video.sh images/ audio/clean.wav output/video.mp4 5

ملاحظات:
  - الصور بتترتب أبجديًا، فسمّيها 01_ 02_ 03_ لو الترتيب مهم.
  - الصورة بتتقص/تتحط في إطار المقاس المحدد من غير ما تتمطّط.
  - لو الصوت أطول من الصور، الفيديو بيقف عند آخر صورة (بسبب -shortest).
HELP
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  usage
  exit 0
fi

IMAGES_DIR="${1:-images}"
AUDIO="${2:-audio/clean.wav}"
OUT="${3:-output/video.mp4}"
PER_IMAGE="${4:-4}"
WIDTH="${WIDTH:-1280}"
HEIGHT="${HEIGHT:-720}"
FPS="${FPS:-30}"
CRF="${CRF:-20}"

if ! command -v ffmpeg >/dev/null 2>&1; then
  cat >&2 <<'ERR'
مش لاقي FFmpeg على الجهاز. ثبّته:

  sudo apt install ffmpeg        # لينكس (Ubuntu/Debian)
  winget install ffmpeg          # ويندوز
  brew install ffmpeg            # ماك

وبعد التثبيت شغّل الأمر تاني.
ERR
  exit 1
fi

if [ ! -d "$IMAGES_DIR" ]; then
  echo "مش لاقي مجلد الصور: $IMAGES_DIR" >&2
  exit 1
fi

if [ ! -f "$AUDIO" ]; then
  echo "مش لاقي ملف الصوت: $AUDIO" >&2
  exit 1
fi

case "$PER_IMAGE" in
  ''|*[!0-9.]*) echo "ثواني لكل صورة لازم تكون رقم (جاي: $PER_IMAGE)" >&2; exit 2 ;;
esac

mkdir -p "$(dirname "$OUT")"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
LIST="$TMP_DIR/list.txt"
: > "$LIST"

count=0
last=""
for f in "$IMAGES_DIR"/*; do
  [ -f "$f" ] || continue
  case "${f,,}" in
    *.png|*.jpg|*.jpeg|*.webp) ;;
    *) continue ;;
  esac
  printf "file '%s'\nduration %s\n" "$(cd "$(dirname "$f")" && pwd)/$(basename "$f")" "$PER_IMAGE" >> "$LIST"
  last="$f"
  count=$((count + 1))
done

if [ "$count" -eq 0 ]; then
  echo "مفيش صور مدعومة في $IMAGES_DIR" >&2
  exit 1
fi

# آخر صورة بتتكرر مرة — FFmpeg بيسيب مدة آخر عنصر في قائمة الـconcat
printf "file '%s'\n" "$(cd "$(dirname "$last")" && pwd)/$(basename "$last")" >> "$LIST"

echo "ب montage: $count صورة × $PER_IMAGE ثانية → $OUT (${WIDTH}x${HEIGHT} @ ${FPS}fps)"

ffmpeg -hide_banner -loglevel error -y \
  -f concat -safe 0 -i "$LIST" \
  -i "$AUDIO" \
  -vf "scale=${WIDTH}:${HEIGHT}:force_original_aspect_ratio=decrease,pad=${WIDTH}:${HEIGHT}:(ow-iw)/2:(oh-ih)/2,setsar=1,format=yuv420p" \
  -r "$FPS" \
  -c:v libx264 -preset medium -crf "$CRF" \
  -c:a aac -b:a 192k \
  -shortest "$OUT"

echo "تم: $OUT"
