#!/usr/bin/env bash
# 09_subs_and_translate.sh — ترجمة ملف الترجمة ثم حرقها على الفيديو.
# الاستخدام:  bash 09_subs_and_translate.sh [subs/transcript.srt] [en] [output/video_silent.mp4]
# محتاج: argostranslate + FFmpeg
set -euo pipefail

SRT="${1:-subs/transcript.srt}"
TARGET="${2:-en}"
VIDEO_IN="${3:-output/video_silent.mp4}"
VIDEO_OUT="output/final.mp4"
AUDIO="${AUDIO:-audio/clean.wav}"

[ -f "$SRT" ] || { echo "مش لاقي $SRT — شغّل 05_transcribe_whispercpp.sh الأول"; exit 1; }
[ -f "$VIDEO_IN" ] || { echo "مش لاقي $VIDEO_IN — شغّل 08_montage_moviepy.py الأول"; exit 1; }

# ١) ترجمة كل سطر في ملف الترجمة (أوفلاين بعد تحميل حزمة اللغة أول مرة)
python3 - "$SRT" "$TARGET" <<'PY'
import sys
import argostranslate.package
import argostranslate.translate

srt_path, target = sys.argv[1], sys.argv[2]
argostranslate.package.update_package_index()
available = argostranslate.package.get_available_packages()
pair = next((p for p in available if p.from_code == "ar" and p.to_code == target), None)
if pair is None:
    raise SystemExit(f"مفيش حزمة ترجمة من ar إلى {target}")
argostranslate.package.install_from_path(pair.download())

translated_path = srt_path.replace(".srt", f".{target}.srt")
with open(srt_path, encoding="utf-8") as src, open(translated_path, "w", encoding="utf-8") as dst:
    for line in src:
        stripped = line.strip()
        if not stripped or stripped.isdigit() or "-->" in stripped:
            dst.write(line)
        else:
            dst.write(argostranslate.translate.translate(stripped, "ar", target) + "\n")
print("الترجمة:", translated_path)
PY

# ٢) دمج الصوت + حرق الترجمة
ffmpeg -hide_banner -loglevel error -y \
  -i "$VIDEO_IN" -i "$AUDIO" \
  -vf "subtitles=${SRT}:force_style='FontSize=22,Outline=1'" \
  -c:v libx264 -preset medium -crf 20 -c:a aac -b:a 192k -shortest "$VIDEO_OUT"

echo "تم: $VIDEO_OUT"
