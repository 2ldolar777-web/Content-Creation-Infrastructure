#!/usr/bin/env bash
# yt_transcript.sh — سحب نص (transcript) من فيديو يوتيوب للبحث والمراجعة.
#
# الاستخدام:
#   bash yt_transcript.sh <رابط يوتيوب> [اللغات] [مجلد الإخراج]
#   bash yt_transcript.sh "https://www.youtube.com/watch?v=XXXX" ar,en research
#
# محتاج: yt-dlp (الأساسي) — ولو مش موجود، بيستخدم youtube-transcript-api لو متثبتة.
#   pip install -U yt-dlp            # الطريقة الأساسية
#   pip install youtube-transcript-api   # بديل لو yt-dlp مش موجود
#
# ملاحظة: استخدمه على محتوى من حقك أو مصرّح بيه بس. مفيش أي مفتاح API هنا.
set -euo pipefail

usage() {
  cat <<'HELP'
yt_transcript.sh — سحب نص فيديو يوتيوب

الاستخدام:
  bash yt_transcript.sh <رابط> [اللغات] [مجلد الإخراج]

الوسائط:
  <رابط>          رابط فيديو يوتيوب (إلزامي)
  [اللغات]        لغات الترجمة مفصولة بفاصلة — افتراضي: ar,en
  [مجلد الإخراج]  افتراضي: research

المخرجات:
  ملف .vtt (لو اشتغل yt-dlp) وملف .txt نضيف جنبه في نفس المجلد.

أمثلة:
  bash yt_transcript.sh "https://www.youtube.com/watch?v=XXXX"
  bash yt_transcript.sh "https://youtu.be/XXXX" ar research

محتاج:
  yt-dlp:                pip install -U yt-dlp
  أو youtube-transcript-api:  pip install youtube-transcript-api

ملاحظات:
  - مفيش أي مفتاح API ولا حساب.
  - التحميل من مصادر مسموح بها فقط.
HELP
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
  usage
  exit 0
fi

URL="${1:-}"
LANGS="${2:-ar,en}"
OUT_DIR="${3:-research}"

if [ -z "$URL" ]; then
  echo "خطأ: لازم تمرّر رابط الفيديو. شغّل: bash yt_transcript.sh --help" >&2
  exit 2
fi

mkdir -p "$OUT_DIR"

have_ytdlp=0
command -v yt-dlp >/dev/null 2>&1 && have_ytdlp=1

have_api=0
if python3 -c "import youtube_transcript_api" >/dev/null 2>&1; then
  have_api=1
fi

if [ "$have_ytdlp" -eq 0 ] && [ "$have_api" -eq 0 ]; then
  cat >&2 <<'ERR'
مش لاقي أداة سحب النص. ثبّت واحدة من الاتنين:

  pip install -U yt-dlp                 # الأساسية (بتسحب الترجمة اليدوية والآلية)
  pip install youtube-transcript-api    # بديل بسيط

وبعد التثبيت شغّل الأمر تاني.
ERR
  exit 1
fi

clean_vtt() {
  python3 - "$OUT_DIR" <<'PY'
import glob
import os
import re
import sys

out_dir = sys.argv[1]
TS = re.compile(r"^\d{1,2}:\d{2}(:\d{2})?[.,]\d{3}\s+-->")
TAG = re.compile(r"<[^>]+>")
written = 0
for path in sorted(glob.glob(os.path.join(out_dir, "*.vtt"))):
    lines, last = [], None
    with open(path, "r", encoding="utf-8", errors="replace") as fh:
        for raw in fh:
            line = raw.strip()
            if not line or line.startswith("WEBVTT") or line.startswith("NOTE"):
                continue
            if TS.match(line) or line.isdigit() or line.startswith("Kind:") or line.startswith("Language:"):
                continue
            text = " ".join(TAG.sub("", line).split())
            if not text or text == last:
                continue
            last = text
            lines.append(text)
    txt_path = os.path.splitext(path)[0] + ".txt"
    with open(txt_path, "w", encoding="utf-8") as fh:
        fh.write("\n".join(lines) + "\n")
    print("نص نضيف:", txt_path, "({} سطر)".format(len(lines)))
    written += 1
if written == 0:
    print("تحذير: مفيش ملف .vtt اتحوّل.", file=sys.stderr)
PY
}

if [ "$have_ytdlp" -eq 1 ]; then
  echo "بسحب الترجمة بـ yt-dlp (لغات: $LANGS) ..."
  yt-dlp \
    --skip-download \
    --write-subs \
    --write-auto-subs \
    --sub-langs "$LANGS" \
    --sub-format vtt \
    --convert-subs vtt \
    -o "$OUT_DIR/%(title)s [%(id)s].%(ext)s" \
    "$URL"
  clean_vtt
else
  echo "yt-dlp مش موجود — بسحب النص بـ youtube-transcript-api ..."
  python3 - "$URL" "$LANGS" "$OUT_DIR" <<'PY'
import re
import sys

from youtube_transcript_api import YouTubeTranscriptApi

url, langs, out_dir = sys.argv[1], sys.argv[2].split(","), sys.argv[3]
match = re.search(r"(?:v=|/shorts/|youtu\.be/)([A-Za-z0-9_-]{6,})", url)
if not match:
    raise SystemExit("مش عارف أطلع رقم الفيديو من الرابط: {}".format(url))
video_id = match.group(1)

api = YouTubeTranscriptApi()
try:
    fetched = api.fetch(video_id, languages=langs)
    items = [{"text": s.text} for s in fetched]
except AttributeError:  # نسخة قديمة من المكتبة
    items = YouTubeTranscriptApi.get_transcript(video_id, languages=langs)

path = "{}/yt_{}.txt".format(out_dir, video_id)
with open(path, "w", encoding="utf-8") as fh:
    fh.write("\n".join(item["text"].replace("\n", " ").strip() for item in items) + "\n")
print("نص نضيف:", path, "({} سطر)".format(len(items)))
PY
fi

echo "تم. الملفات في: $OUT_DIR"
