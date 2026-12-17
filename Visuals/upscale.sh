#!/usr/bin/env bash
# upscale.sh — تكبير وتحسين الصور بـ Real-ESRGAN (محليًا).
#
# الاستخدام:
#   bash upscale.sh <صورة أو مجلد> [مجلد الإخراج]
#   bash upscale.sh images/ images/upscaled
#
# محتاج: Real-ESRGAN — واحدة من النسختين:
#   1) النسخة التنفيذية realesrgan-ncnn-vulkan (Vulkan، بتشتغل على كارت شاشة):
#      https://github.com/xinntao/Real-ESRGAN/releases
#      حطها في PATH أو حدّد REALESRGAN_BIN=/path/to/realesrgan-ncnn-vulkan
#   2) نسخة بايثون من المستودع نفسه:
#      git clone https://github.com/xinntao/Real-ESRGAN
#      pip install -r Real-ESRGAN/requirements.txt
#      ثم: REALESRGAN_DIR=/path/to/Real-ESRGAN bash upscale.sh images/
#
# الرخصة: BSD-3-Clause. الموديلات مش جوه المستودع ده — بتتحمّل بره.
# مفيش أي مفتاح API.
set -euo pipefail

usage() {
  cat <<'HELP'
upscale.sh — تكبير وتحسين الصور بـ Real-ESRGAN

الاستخدام:
  bash upscale.sh <صورة أو مجلد> [مجلد الإخراج]

الوسائط:
  <صورة أو مجلد>   ملف صورة، أو مجلد فيه صور
  [مجلد الإخراج]   افتراضي: <المدخل>/upscaled لو المدخل مجلد، أو images/upscaled

متغيّرات البيئة:
  REALESRGAN_BIN    مسار realesrgan-ncnn-vulkan (النسخة التنفيذية)
  REALESRGAN_DIR    مسار مجلد Real-ESRGAN لو هتستخدم نسخة بايثون
  REALESRGAN_MODEL  اسم الموديل (افتراضي: realesrgan-x4plus)
  SCALE             معامل التكبير: 2 أو 3 أو 4 (افتراضي: 4)

المدخلات المدعومة: png, jpg, jpeg, webp, bmp

محتاج:
  النسخة التنفيذية: https://github.com/xinntao/Real-ESRGAN/releases
  أو نسخة بايثون:   git clone https://github.com/xinntao/Real-ESRGAN

أمثلة:
  bash upscale.sh images/
  REALESRGAN_BIN=/opt/realesrgan/realesrgan-ncnn-vulkan SCALE=2 bash upscale.sh images/

ملاحظات:
  - الرخصة BSD-3-Clause.
  - الموديلات بتتحمّل مع النسخة التنفيذية أو من المستودع الأصلي، مش من هنا.
HELP
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  usage
  exit 0
fi

IN="${1:-}"
OUT_DIR="${2:-}"
REALESRGAN_BIN="${REALESRGAN_BIN:-}"
REALESRGAN_DIR="${REALESRGAN_DIR:-}"
MODEL_NAME="${REALESRGAN_MODEL:-realesrgan-x4plus}"
SCALE="${SCALE:-4}"

if [ -z "$IN" ]; then
  echo "خطأ: لازم تمرّر صورة أو مجلد. شغّل: bash upscale.sh --help" >&2
  exit 2
fi

if [ ! -e "$IN" ]; then
  echo "مش لاقي المدخل: $IN" >&2
  exit 1
fi

case "$SCALE" in
  2|3|4) ;;
  *) echo "SCALE لازم يكون 2 أو 3 أو 4 (جاي: $SCALE)" >&2; exit 2 ;;
esac

# ١) النسخة التنفيذية (ncnn/vulkan)
if [ -z "$REALESRGAN_BIN" ] && command -v realesrgan-ncnn-vulkan >/dev/null 2>&1; then
  REALESRGAN_BIN="$(command -v realesrgan-ncnn-vulkan)"
fi

use_bin=0
if [ -n "$REALESRGAN_BIN" ] && [ -x "$REALESRGAN_BIN" ]; then
  use_bin=1
fi

# ٢) نسخة بايثون
py_script=""
if [ "$use_bin" -eq 0 ] && [ -n "$REALESRGAN_DIR" ] && [ -f "$REALESRGAN_DIR/inference_realesrgan.py" ]; then
  py_script="$REALESRGAN_DIR/inference_realesrgan.py"
fi

if [ "$use_bin" -eq 0 ] && [ -z "$py_script" ]; then
  cat >&2 <<'ERR'
مش لاقي Real-ESRGAN على الجهاز. اختار طريقة تثبيت:

  ١) النسخة التنفيذية (أسهل، بتشتغل على كارت شاشة بـ Vulkan):
     نزّل من https://github.com/xinntao/Real-ESRGAN/releases
     حط realesrgan-ncnn-vulkan في PATH أو حدّد:
       REALESRGAN_BIN=/path/to/realesrgan-ncnn-vulkan

  ٢) نسخة بايثون من المستودع الأصلي:
     git clone https://github.com/xinntao/Real-ESRGAN
     pip install -r Real-ESRGAN/requirements.txt
     REALESRGAN_DIR=/path/to/Real-ESRGAN

وبعد التثبيت شغّل الأمر تاني.
ERR
  exit 1
fi

ext_ok() {
  case "${1,,}" in
    *.png|*.jpg|*.jpeg|*.webp|*.bmp) return 0 ;;
    *) return 1 ;;
  esac
}

run_one() {
  local src="$1"
  if [ "$use_bin" -eq 1 ]; then
    "$REALESRGAN_BIN" -i "$src" -o "$OUT_DIR" -s "$SCALE" -n "$MODEL_NAME"
  else
    python3 "$py_script" -i "$src" -o "$OUT_DIR" -s "$SCALE" -n "$MODEL_NAME"
  fi
  echo "تم: $src"
}

if [ -d "$IN" ]; then
  OUT_DIR="${OUT_DIR:-$IN/upscaled}"
  mkdir -p "$OUT_DIR"
  count=0
  for f in "$IN"/*; do
    [ -f "$f" ] || continue
    ext_ok "$f" || continue
    run_one "$f"
    count=$((count + 1))
  done
  if [ "$count" -eq 0 ]; then
    echo "مفيش صور مدعومة في $IN" >&2
    exit 1
  fi
  echo "خلص: $count صورة في $OUT_DIR"
else
  OUT_DIR="${OUT_DIR:-images/upscaled}"
  mkdir -p "$OUT_DIR"
  ext_ok "$IN" || { echo "امتداد مش مدعوم: $IN" >&2; exit 1; }
  run_one "$IN"
fi
