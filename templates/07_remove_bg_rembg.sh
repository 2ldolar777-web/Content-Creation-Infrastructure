#!/usr/bin/env bash
# 07_remove_bg_rembg.sh — إزالة خلفية كل الصور في مجلد.
# الاستخدام:  bash 07_remove_bg_rembg.sh [images] [images/nobg]
# محتاج: pip install "rembg[cpu,cli]"
set -euo pipefail

IN_DIR="${1:-images}"
OUT_DIR="${2:-images/nobg}"
mkdir -p "$OUT_DIR"

command -v rembg >/dev/null 2>&1 || { echo "rembg مش متثبّت: pip install \"rembg[cpu,cli]\""; exit 1; }

n=0
for f in "$IN_DIR"/*.{png,jpg,jpeg,webp}; do
  [ -e "$f" ] || continue
  case "$f" in *"/nobg/"*) continue ;; esac
  base="$(basename "${f%.*}")"
  echo "→ $base"
  rembg i "$f" "$OUT_DIR/$base.png"
  n=$((n+1))
done
echo "تم: $n صورة في $OUT_DIR"
