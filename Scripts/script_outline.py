#!/usr/bin/env python3
"""مخطط سكريبت Markdown من فكرة + مادة بحثية.

الاستخدام:
    python3 script_outline.py --idea "فكرة الفيديو" --research research/
    python3 script_outline.py --idea-file idea.txt --research research/ extra.md --minutes 8

بيطلع ملف Markdown فيه: مقدمة، نقاط السكريبت مرتبة، خاتمة، توقيت تقريبي لكل جزء،
وقائمة المصادر اللي اتقرأت.

محتاج: Python 3.9+ بس — مفيش أي مكتبة خارجية، مفيش أي مفتاح API.
"""

import argparse
import os
import re
import sys
from datetime import date

HELP_TEXT = """script_outline.py — فكرة + مادة بحثية → مخطط سكريبت Markdown

الاستخدام:
  python3 script_outline.py --idea "فكرة الفيديو" --research research/ --minutes 6

الوسائط:
  --idea "نص"        فكرة الفيديو في سطر واحد.
  --idea-file ملف    ملف نصي فيه الفكرة بدل --idea.
  --research مسارات  ملفات أو مجلدات البحث (md/txt/rst). الافتراضي: research
  --minutes رقم      مدة الفيديو المستهدفة بالدقايق (افتراضي 5).
  --max-points رقم   أقصى عدد نقاط في المتن (افتراضي 12، و0 = بلا حد).
  --title نص         عنوان المخطط (افتراضي: أول 70 حرف من الفكرة).
  --out ملف          ملف المخرج (افتراضي script_outline.md).
  -h, --help         عرض المساعدة والخروج.

المخرجات:
  ملف Markdown فيه: المقدمة، نقاط المتن بتوقيت مقترح، الخاتمة، وقائمة المصادر.

محتاج:
  Python 3.9+ بس — مفيش مكتبات خارجية ومفيش أي مفتاح API.

أمثلة:
  python3 script_outline.py --idea "ليه الصبر أهم من الموهبة" --research research/
  python3 script_outline.py --idea-file idea.txt --research research/ extra.md --minutes 8
"""


TEXT_EXT = (".md", ".markdown", ".txt", ".rst")
HEADING = re.compile(r"^\s{0,3}#{1,6}\s+")
BULLET = re.compile(r"^\s*(?:[-*+]|\d{1,2}[.)])\s+")
SENTENCE = re.compile(r"[^.!?؟]+[.!?؟]")


def read_text(path):
    with open(path, "r", encoding="utf-8", errors="replace") as fh:
        return fh.read()


def collect_files(items):
    """بياخد ملفات ومجلدات ويرجع قائمة ملفات نصية مرتبة."""
    files = []
    for item in items:
        if os.path.isdir(item):
            for root, dirs, names in os.walk(item):
                dirs[:] = sorted(d for d in dirs if not d.startswith("."))
                for name in sorted(names):
                    if name.lower().endswith(TEXT_EXT):
                        files.append(os.path.join(root, name))
        elif os.path.isfile(item):
            files.append(item)
        else:
            print("تحذير: مش لاقي {} — هتخطّاه".format(item), file=sys.stderr)
    return files


def clean(text):
    text = re.sub(r"[*_`>#]", "", text)
    return " ".join(text.split())


def points_from(text, limit):
    """بترجع (عناوين, نقاط) من نص بحثي واحد."""
    heads, points = [], []
    for raw in text.splitlines():
        line = raw.strip()
        if not line:
            continue
        if HEADING.match(line):
            title = clean(HEADING.sub("", line))
            if title and title not in heads:
                heads.append(title)
            continue
        if BULLET.match(line):
            item = clean(BULLET.sub("", line))
            if len(item) > 15 and item not in points:
                points.append(item)
    if not points:
        for chunk in SENTENCE.findall(clean(text)):
            item = chunk.strip()
            if len(item) > 40 and item not in points:
                points.append(item)
            if len(points) >= limit:
                break
    return heads, points[:limit]


def fmt(sec):
    return "{}:{:02d}".format(sec // 60, sec % 60)


def build(args, files):
    total = max(60, int(round(args.minutes * 60)))
    intro = max(15, int(total * 0.10))
    outro = max(15, int(total * 0.15))
    body = max(30, total - intro - outro)

    points, heads, sources = [], [], []
    for path in files:
        h, p = points_from(read_text(path), args.max_points)
        heads.extend(x for x in h if x not in heads)
        points.extend(x for x in p if x not in points)
        sources.append((path, os.path.getsize(path)))

    if args.max_points > 0:
        points = points[: args.max_points]

    title = args.title or args.idea[:70]
    out = []
    out.append("# مخطط سكريبت: {}".format(title))
    out.append("")
    out.append("- **الفكرة:** {}".format(args.idea))
    out.append("- **المدة المستهدفة:** {} دقيقة ({})".format(args.minutes, fmt(total)))
    out.append("- **المصادر المقروءة:** {}".format(len(files)))
    out.append("- **تاريخ التوليد:** {}".format(date.today().isoformat()))
    out.append("")

    out.append("## خطة التوقيت")
    out.append("")
    out.append("| الجزء | من | لـ | المدة |")
    out.append("|---|---|---|---|")
    out.append("| المقدمة (خطاف) | {} | {} | {} |".format(
        fmt(0), fmt(intro), fmt(intro)))
    out.append("| المتن | {} | {} | {} |".format(
        fmt(intro), fmt(intro + body), fmt(body)))
    out.append("| الخاتمة + دعوة لتفاعل | {} | {} | {} |".format(
        fmt(intro + body), fmt(total), fmt(outro)))
    out.append("")

    out.append("## المقدمة ({} – {})".format(fmt(0), fmt(intro)))
    out.append("")
    out.append("- **الخطاف:** جملة واحدة تخلّي المشاهد يكمل — سؤال أو رقم مفاجئ عن: {}".format(
        args.idea))
    out.append("- **وعد الفيديو:** إيه اللي المشاهد هيطلع بيه في الآخر.")
    out.append("- **تمهيد:** جملة واحدة توصّل للنقطة الأولى.")
    out.append("")

    out.append("## المتن ({} – {})".format(fmt(intro), fmt(intro + body)))
    out.append("")
    if points:
        slot = max(10, body // max(1, len(points)))
        cursor = intro
        for i, point in enumerate(points, start=1):
            out.append("{}. **{}** — ({})".format(i, point, fmt(cursor)))
            cursor += slot
        out.append("")
    else:
        out.append("_مفيش نقاط اتلقطت من البحث — حط مادة بحثية أو اكتب النقاط هنا بنفسك._")
        out.append("")

    out.append("## الخاتمة ({})".format(fmt(intro + body)))
    out.append("")
    out.append("- **تلخيص في جملتين:** أهم حاجة اتقالت.")
    out.append("- **خطوة تالية للمشاهد:** حاجة يعملها دلوقتي.")
    out.append("")

    if heads:
        out.append("## محاور من البحث (للمراجعة)")
        out.append("")
        for h in heads:
            out.append("- {}".format(h))
        out.append("")

    out.append("## المصادر اللي اتقرأت")
    out.append("")
    if sources:
        for path, size in sources:
            out.append("- `{}` ({} بايت)".format(path, size))
    else:
        out.append("_مفيش مصادر — المخطط اتبنى من الفكرة لوحدها._")
    out.append("")

    out.append("## قبل التسجيل")
    out.append("")
    out.append("- راجع كل رقم أو ادعاء في النقاط، وارجع للمصدر اللي فوق.")
    out.append("- اقرأه بصوت عالي مرة واحدة، وامسح أي جملة طويلة.")
    out.append("- لو السكريبت هيتحوّل لصوت: سطر واحد لكل جملة في `script.txt`.")
    out.append("")
    return "\n".join(out), len(points)


def main(argv=None):
    parser = argparse.ArgumentParser(
        add_help=False,
        description="بيجمع فكرة + مادة بحثية في مخطط سكريبت Markdown جاهز.",
        epilog="مثال: python3 script_outline.py --idea \"ليه الصبر أهم من الموهبة\" "
               "--research research/ --minutes 6",
        formatter_class=argparse.RawDescriptionHelpFormatter,
    )
    parser.add_argument("-h", "--help", action="store_true",
                        help="عرض المساعدة والخروج.")
    parser.add_argument("--idea", help="فكرة الفيديو في سطر واحد.")
    parser.add_argument("--idea-file", help="ملف نصي فيه الفكرة بدل --idea.")
    parser.add_argument("--research", nargs="*", default=[],
                        help="ملفات أو مجلدات البحث (md/txt). الافتراضي: research/")
    parser.add_argument("--minutes", type=float, default=5.0,
                        help="مدة الفيديو المستهدفة بالدقايق (افتراضي 5).")
    parser.add_argument("--max-points", type=int, default=12,
                        help="أقصى عدد نقاط في المتن (افتراضي 12، و0 = بلا حد).")
    parser.add_argument("--title", help="عنوان المخطط (افتراضي: أول 70 حرف من الفكرة).")
    parser.add_argument("--out", default="script_outline.md",
                        help="مسار ملف المخرج (افتراضي script_outline.md).")
    args = parser.parse_args(argv)

    if args.help:
        print(HELP_TEXT)
        return 0

    if args.idea_file:
        if not os.path.isfile(args.idea_file):
            print("مش لاقي ملف الفكرة: {}".format(args.idea_file), file=sys.stderr)
            return 1
        args.idea = read_text(args.idea_file).strip()
    if not args.idea:
        parser.error("لازم --idea أو --idea-file")

    research = args.research or ["research"]
    files = collect_files(research)
    if not files:
        print("تحذير: مفيش ملفات بحث في {} — المخطط هيتبنى من الفكرة لوحدها".format(
            ", ".join(research)), file=sys.stderr)

    text, point_count = build(args, files)
    out_dir = os.path.dirname(os.path.abspath(args.out))
    if out_dir:
        os.makedirs(out_dir, exist_ok=True)
    with open(args.out, "w", encoding="utf-8") as fh:
        fh.write(text)
    print("تم: {} ({} مصدر، {} نقطة)".format(args.out, len(files), point_count))
    return 0


if __name__ == "__main__":
    sys.exit(main())
