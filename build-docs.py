#!/usr/bin/env python3
"""يولّد TOOLS.md وجداول المجلدات من data/tools.json — مفيش رقم مكتوب بإيد هنا."""
import json, re, sys, pathlib

ROOT = pathlib.Path(__file__).resolve().parent
CATS = ['Scripts', 'Audio', 'Visuals', 'Video_Automation']
TITLES = {
    'Scripts': 'Scripts — الأفكار والبحث والسكريبت',
    'Audio': 'Audio — الصوت',
    'Visuals': 'Visuals — الصور',
    'Video_Automation': 'Video_Automation — المونتاج والترجمة',
}
data = json.load(open(ROOT / 'data/tools.json', encoding='utf-8'))
excluded = json.load(open(ROOT / 'data/excluded.json', encoding='utf-8'))['items']

AR = str.maketrans('0123456789', '٠١٢٣٤٥٦٧٨٩')
def ar(n):
    return str(n).translate(AR)

def clean(s):
    if not s:
        return ''
    s = re.sub(r'^[#*\s]+', '', s).strip()
    return s[:60]

def lic(t):
    spdx = t['license_spdx']
    f = t['license_file'] or 'مفيش ملف رخصة'
    if spdx:
        return f'`{spdx}` · `{f}`'
    hint = clean(t.get('license_file_first_line'))
    return f'ملف رخصة موجود · معرّف SPDX غير متحقق · `{f}`' + (f' ({hint})' if hint else '')

def row(t):
    d = (t['last_commit'] or '')[:10]
    if not t.get('verified_at') or not t.get('source'):
        d = '[غير متحقق]'
    return f"| [{t['repo'].split('/')[-1]}]({t['url']}) | {t['role_ar']} | {lic(t)} | {d} | {t['stars']} |"

def table(cat):
    items = [t for t in data['tools'] if t['category'] == cat]
    out = [f'**{ar(len(items))} أداة** — كلها مقيسة من GitHub API في `{data["measured_at"]}`.', '',
           '| الأداة | بتعمل إيه | الرخصة · ملفها | آخر كوميت (حتى `verified_at`) | ★ |',
           '|---|---|---|---|---|']
    out += [row(t) for t in items]
    return '\n'.join(out)

def tools_md():
    c = data['counts']
    L = ['# الأدوات — كل رقم هنا مقيس من المصدر', '',
         f'**آخر دورة قياس: `{data["measured_at"]}`.** المصدر: {data["measured_from"]}.',
         'لكل أداة **وقت قياس بالثانية** (`verified_at`) و**مصدر** (`source`) جوه `data/tools.json`. أداة بلا وقت قياس بتتعرض `[غير متحقق]` — ومش بتتحسب متحققة.',
         f'**شرط الإدراج:** المستودع مش مؤرشف **و** آخر كوميت على الفرع الافتراضي خلال **{ar(data["cutoff_days"])} يوم** (يعني بعد `{data["cutoff_date"]}`).',
         '**الرخصة مش شرط إدراج ولا شرط استبعاد** — بتتسجل زي ما هي. المستبعد بس: مؤرشف، أو آخر نشاطه أقدم من سنة.', '',
         f'**العدد: {ar(c["total"])} أداة** — ' + ' · '.join(f'{k} {ar(c[k])}' for k in CATS) + '.', '',
         '> الجدول ده **مولَّد** من `data/tools.json` بـ`python3 build-docs.py`. متعدّلوش بإيد — عدّلوا البيانات وأعيدوا التوليد.', '']
    for cat in CATS:
        L += [f'## {TITLES[cat]}', '', table(cat), '']
    L += ['## حقول غير متحققة (باسمها)', '',
          'الحقول اللي GitHub API مردّش عليها بقيمة قابلة للتصنيف. مكتوبة هنا بدل ما نخمّنها:', '',
          '| الأداة | الحقل | اللي عندنا بدلًا منه |', '|---|---|---|']
    for t in data['tools']:
        if t['unverified']:
            L.append(f"| {t['repo']} | `{'`, `'.join(t['unverified'])}` | {clean(t.get('license_file_first_line')) or 'مفيش'} |")
    L += ['', '## أدوات اتفحصت واتشالت — بالسبب المقيس', '',
          f'عددها **{ar(len(excluded))}**. كل واحدة اتشالت بسبب **حالة المستودع**، مش بسبب رخصتها.', '',
          '| الأداة | السبب | الرخصة | آخر كوميت |', '|---|---|---|---|']
    for e in excluded:
        L.append(f"| [{e['repo']}]({e['url']}) | {e['exclusion_reason']} | {e['license_spdx'] or 'غير مصنّفة آليًا'} | {(e['last_commit'] or '—')[:10]} |")
    agpl = [t for t in data['tools'] if t.get('license_note_ar')]
    if agpl:
        L += ['', f'## أدوات برخصة AGPL-3.0 ({ar(len(agpl))})', '',
              '**حقيقة موثقة، مش تحذير ولا منع:** AGPL فيها التزامات إضافية لو اتشغّلت كخدمة شبكة. باقي الأدوات في المستودع مش عليها نفس الالتزام.', '',
              '| الأداة | الرخصة | ملاحظة |', '|---|---|---|']
        for t in agpl:
            L.append(f"| [{t['repo'].split('/')[-1]}]({t['url']}) | `{t['license_spdx']}` · `{t['license_file']}` | {t['license_note_ar']} |")
    L += ['', '## تحقّق بنفسك', '',
          '```bash', 'bash verify.sh            # يقيس كل أداة تاني من GitHub API ويقارن بالبيانات', 'bash verify.sh --only Audio # مجلد واحد بس', '```', '',
          'لو رقم اتغيّر على GitHub بعد تاريخ القياس، السكربت بيقولك **القيمة القديمة والقيمة الجديدة** ويخرج بكود فشل. '
          'ده معناه إن البيانات عجزت عن الواقع، مش إن السكربت بايظ.', '']
    return '\n'.join(L)

def inject(path, block_id, body):
    p = ROOT / path
    txt = p.read_text(encoding='utf-8')
    start = f'<!-- BEGIN GENERATED:{block_id} -->'
    end = f'<!-- END GENERATED:{block_id} -->'
    if start not in txt or end not in txt:
        print(f'!! {path}: markers {block_id} not found'); return False
    pre = txt.split(start)[0]
    post = txt.split(end)[1]
    p.write_text(f'{pre}{start}\n{body}\n{end}{post}', encoding='utf-8')
    return True

missing = [t['repo'] for t in data['tools'] if not t.get('verified_at') or not t.get('source')]
if missing:
    print('!! أدوات بلا وقت قياس أو مصدر (بتتعرض كـ[غير متحقق]):', ', '.join(missing))
(ROOT / 'TOOLS.md').write_text(tools_md(), encoding='utf-8')
print('wrote TOOLS.md')
if missing:
    raise SystemExit(1)

c = data['counts']
stats = ['| المجلد | عدد الأدوات المتحققة |', '|---|---|']
for cat in CATS:
    stats.append(f'| `{cat}/` | {ar(c[cat])} |')
stats.append(f'| **الإجمالي** | **{ar(c["total"])}** |')
stats.append('')
stats.append(f'آخر قياس: `{data["measured_at"]}` — من GitHub API. التفاصيل في [TOOLS.md](TOOLS.md).')
inject('README.md', 'stats', '\n'.join(stats))

for cat in CATS:
    body = '\n'.join(['', '## كل أدوات المجلد (مولّد من `data/tools.json`)', '', table(cat), '',
                      'الأرقام فوق مقيسة من GitHub API، ومفيش رقم مكتوب بإيد. للتحقق: `bash verify.sh --only ' + cat + '`.', ''])
    inject(f'{cat}/README.md', 'table', body)
print('injected tables into READMEs')
