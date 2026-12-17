#!/usr/bin/env bash
# 10_run_all.sh — يشغّل خط الإنتاج كله بالترتيب.
# الاستخدام:  bash 10_run_all.sh "موضوع الفيديو"
# كل خطوة بتتخطى لو مخرجها موجود، فتقدر توقف وتكمّل في أي وقت.
set -euo pipefail
cd "$(dirname "$0")/.."

TOPIC="${1:-بدون عنوان}"
mkdir -p audio images subs output research

echo "== ١) البحث والمصادر"
bash templates/02_research_and_fetch.sh "$TOPIC"

echo "== ٢) الصوت من السكريبت"
if [ ! -f audio/raw.wav ]; then
  bash templates/03_tts_piper.sh script.txt models/ar.onnx
else
  echo "   موجود بالفعل: audio/raw.wav"
fi

echo "== ٣) تنظيف الصوت"
if [ ! -f audio/clean.wav ]; then
  bash templates/04_clean_audio_deepfilter.sh audio/raw.wav audio/clean.wav
else
  echo "   موجود بالفعل: audio/clean.wav"
fi

echo "== ٤) تفريغ للتحقق"
if [ ! -f subs/transcript.srt ]; then
  bash templates/05_transcribe_whispercpp.sh audio/clean.wav ar
else
  echo "   موجود بالفعل: subs/transcript.srt"
fi

echo "== ٥) الصور (محتاج ComfyUI شغال + comfy_workflow_api.json)"
if [ -f comfy_workflow_api.json ]; then
  python3 templates/06_images_comfyui.py "$TOPIC" 1 || echo "   تحذير: التوليد فشل — كمّل بصورك"
  bash templates/07_remove_bg_rembg.sh images images/nobg || true
else
  echo "   مفيش comfy_workflow_api.json — حطّ صورك في images/ وكمّل"
fi

echo "== ٦) المونتاج"
python3 templates/08_montage_moviepy.py images audio/clean.wav output/video_silent.mp4

echo "== ٧) الترجمة والحرق"
bash templates/09_subs_and_translate.sh subs/transcript.srt en output/video_silent.mp4

echo
echo "خلصت. الفيديو النهائي: output/final.mp4"
