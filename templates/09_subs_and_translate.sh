#!/usr/bin/env bash
# 09_subs_and_translate.sh — ترجمة ملف الترجمة ثم حرقها على الفيديو.
# الاستخدام:  bash 09_subs_and_translate.sh [subs/transcript.srt] [en] [output/video_silent.mp4]
# لو مش عايز ترجمة: مرّر "" في المكان التاني وهيرقى يحرق الترجمة الأصلية زي ما هي.
# محتاج: argostranslate + FFmpeg
set -euo pipefail

SRT="${1:-subs/transcript.srt}"
TARGET="${2:-en}"
VIDEO_IN="${3:-output/video_silent.mp4}"
VIDEO_OUT="output/final.mp4"
AUDIO="${AUDIO:-audio/clean.wav}"
SOURCE_LANG="${SOURCE_LANG:-ar}"
BURN="$SRT"

[ -f "$SRT" ] || { echo "مش لاقي $SRT — شغّل 05_transcribe_whispercpp.sh الأول"; exit 1; }
[ -f "$VIDEO_IN" ] || { echo "مش لاقي $VIDEO_IN — شغّل 08_montage_moviepy.py الأول"; exit 1; }

# ١) ترجمة كل سطر في ملف الترجمة (أوفلاين بعد تحميل حزمة اللغة أول مرة)
if [ -n "$TARGET" ] && [ "$TARGET" != "$SOURCE_LANG" ]; then
python3 - "$SRT" "$TARGET" "$SOURCE_LANG" <<'PY'
import sys
import argostranslate.package
import argostranslate.translate

srt_path, target, source = sys.argv[1], sys.argv[2], sys.argv[3]
argostranslate.package.update_package_index()
available = argostranslate.package.get_available_packages()
pair = next((p for p in available if p.from_code == source and p.to_code == target), None)
if pair is None:
    raise SystemExit(f"مفيش حزمة ترجمة من {source} إلى {target}")
argostranslate.package.install_from_path(pair.download())

translated_path = srt_path.replace(".srt", f".{target}.srt")
with open(srt_path, encoding="utf-8") as src, open(translated_path, "w", encoding="utf-8") as dst:
    for line in src:
        stripped = line.strip()
        if not stripped or stripped.isdigit() or "-->" in stripped:
            dst.write(line)
        else:
            dst.write(argostranslate.translate.translate(stripped, source, target) + "\n")
print("الترجمة:", translated_path)
PY
  TRANSLATED="${SRT%.srt}.$TARGET.srt"
  if [ -f "$TRANSLATED" ]; then BURN="$TRANSLATED"; fi
fi

# ٢) دمج الصوت + حرق الترجمة (المرجّمة لو اتعملت، وإلا الأصلية)
echo "بحرق: $BURN"
ffmpeg -hide_banner -loglevel error -y \
  -i "$VIDEO_IN" -i "$AUDIO" \
  -vf "subtitles=${BURN}:force_style='FontSize=22,Outline=1'" \
  -c:v libx264 -preset medium -crf 20 -c:a aac -b:a 192k -shortest "$VIDEO_OUT"

echo "تم: $VIDEO_OUT"
