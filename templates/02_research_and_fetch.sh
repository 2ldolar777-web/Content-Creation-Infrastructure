#!/usr/bin/env bash
# 02_research_and_fetch.sh
# بيجهّز مجلد بحث ويحوّل كل مصدر لملف Markdown واحد ورا التاني.
# الاستخدام:  bash 02_research_and_fetch.sh "موضوع الفيديو"
# محتاج: yt-dlp و markitdown (pip install yt-dlp 'markitdown[all]')
set -euo pipefail

TOPIC="${1:?الاستخدام: bash 02_research_and_fetch.sh \"موضوع الفيديو\"}"
STAMP="$(date +%Y%m%d-%H%M)"
DIR="research/$STAMP"
mkdir -p "$DIR"
echo "مجلد البحث: $DIR"

# ١) حوّل أي مستند عندك (PDF / DOCX / PPTX / HTML) لـ Markdown
#    حطّ الملفات في $DIR/sources/ الأول، وبعدين:
if [ -d "$DIR/sources" ]; then
  for f in "$DIR"/sources/*; do
    [ -e "$f" ] || continue
    case "$f" in
      *.md) continue ;;
    esac
    echo "→ تحويل: $(basename "$f")"
    markitdown "$f" > "${f}.md" || echo "  تحذير: فشل تحويل $f"
  done
fi

# ٢) نص فيديو يوتيوب (محتوى من حقك أو مسموح بتحميله فقط)
#    yt-dlp --skip-download --write-auto-subs --sub-langs "ar.*,en.*" \
#           --sub-format vtt -o "$DIR/source-%(id)s.%(ext)s" "<الرابط>"

# ٣) اسأل سؤال البحث (gpt-researcher) وحدّد المزوّد قبل التشغيل
#    مثال بموديل محلي على Ollama (صفر تكلفة):
#      export OLLAMA_BASE_URL=http://localhost:11434
#      python -m gpt_researcher --query "سؤال البحث" --report_type research_report
#    أو شغّل Ollama مباشرة:
#      ollama run llama3.1 "لخّص المصادر اللي في $DIR في ١٠ نقاط بمصادرها"

# ٤) فهرس سريع لكل اللي اتجمّع
{
  echo "# فهرس البحث — $TOPIC"
  echo
  echo "التاريخ: $STAMP"
  echo
  for f in "$DIR"/*.md "$DIR"/sources/*.md; do
    [ -e "$f" ] || continue
    echo "## $(basename "$f")"
    head -20 "$f"
    echo
  done
} > "$DIR/INDEX.md"

echo "خلاص. الفهرس: $DIR/INDEX.md"
