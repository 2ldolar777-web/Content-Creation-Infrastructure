#!/usr/bin/env bash
# remove_bg.sh — إزالة خلفية الصور بـ rembg (محليًا).
#
# الاستخدام:
#   bash remove_bg.sh <صورة أو مجلد> [مجلد الإخراج]
#   bash remove_bg.sh images/ images/nobg
#
# محتاج: rembg
#   pip install "rembg[cpu,cli]"
#
# ملاحظة: أول تشغيل بينزّل موديل rembg (بيتحمّل في مجلد الكاش بتاعك، مش في المستودع).
# مفيش أي مفتاح API ولا خدمة مدفوعة.
set -euo pipefail

usage() {
  cat <<'HELP'
remove_bg.sh — إزالة خلفية الصور (PNG بخلفية شفافة)

الاستخدام:
  bash remove_bg.sh <صورة أو مجلد> [مجلد الإخراج]

الوسائط:
  <صورة أو مجلد>   ملف صورة، أو مجلد فيه صور
  [مجلد الإخراج]   افتراضي: <المدخل>/nobg لو المدخل مجلد، أو images/nobg

متغيّرات البيئة:
  REMBG_MODEL      موديل rembg (افتراضي: birefnet-general لو متاح، وإلا الافتراضي)

المدخلات المدعومة: png, jpg, jpeg, webp, bmp, tiff

محتاج:
  pip install "rembg[cpu,cli]"

أمثلة:
  bash remove_bg.sh images/
  bash remove_bg.sh images/scene01.png out/scene01.png

ملاحظات:
  - الصور الشفافة بتطلع PNG بنفس اسم الصورة الأصلي.
  - مفيش أي مفتاح API؛ الموديل بيتحمّل مرة واحدة على الجهاز.
HELP
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  usage
  exit 0
fi

IN="${1:-}"
OUT_DIR="${2:-}"

if [ -z "$IN" ]; then
  echo "خطأ: لازم تمرّر صورة أو مجلد. شغّل: bash remove_bg.sh --help" >&2
  exit 2
fi

if [ ! -e "$IN" ]; then
  echo "مش لاقي المدخل: $IN" >&2
  exit 1
fi

rembg_cmd=""
if command -v rembg >/dev/null 2>&1; then
  rembg_cmd="rembg"
elif python3 -c "import rembg" >/dev/null 2>&1; then
  rembg_cmd="python3 -m rembg"
fi

if [ -z "$rembg_cmd" ]; then
  cat >&2 <<'ERR'
مش لاقي rembg على الجهاز. ثبّته:

  pip install "rembg[cpu,cli]"

(لو عندك كارت NVIDIA: pip install "rembg[gpu,cli]")

وبعد التثبيت شغّل الأمر تاني.
ERR
  exit 1
fi

ext_ok() {
  case "${1,,}" in
    *.png|*.jpg|*.jpeg|*.webp|*.bmp|*.tif|*.tiff) return 0 ;;
    *) return 1 ;;
  esac
}

run_one() {
  local src="$1" dst="$2"
  # shellcheck disable=SC2086
  $rembg_cmd i "$src" "$dst"
  echo "تم: $dst"
}

if [ -d "$IN" ]; then
  OUT_DIR="${OUT_DIR:-$IN/nobg}"
  mkdir -p "$OUT_DIR"
  count=0
  for f in "$IN"/*; do
    [ -f "$f" ] || continue
    ext_ok "$f" || continue
    name="$(basename "${f%.*}")"
    run_one "$f" "$OUT_DIR/$name.png"
    count=$((count + 1))
  done
  if [ "$count" -eq 0 ]; then
    echo "مفيش صور مدعومة في $IN" >&2
    exit 1
  fi
  echo "خلص: $count صورة في $OUT_DIR"
else
  OUT_DIR="${OUT_DIR:-images/nobg}"
  mkdir -p "$OUT_DIR"
  ext_ok "$IN" || { echo "امتداد مش مدعوم: $IN" >&2; exit 1; }
  name="$(basename "${IN%.*}")"
  run_one "$IN" "$OUT_DIR/$name.png"
fi
