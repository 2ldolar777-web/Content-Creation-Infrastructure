#!/usr/bin/env bash
# verify.sh — يقيس كل أداة في data/tools.json تاني من GitHub API ويقارنها باللي مكتوب.
#
# الاستخدام:
#   ./verify.sh                 # كل الأدوات
#   ./verify.sh --only Audio    # مجلد واحد
#   ./verify.sh --limit 5       # أول ٥ أدوات (للتجربة السريعة)
#   ./verify.sh --json          # مخرجات JSON للبرامج
#
# محتاج: curl + python3. التوكن اختياري بس بيخلي الحد أعلى:
#   GITHUB_TOKEN=ghp_xxx ./verify.sh
#
# كود الخروج: 0 = كل حاجة مطابقة · 1 = فيه اختلاف · 2 = فيه حقول مااتقاستش
set -uo pipefail
cd "$(dirname "$0")"
exec python3 - "$@" <<'PY'
import json, os, sys, urllib.request, urllib.error, datetime

args = sys.argv[1:]
only = None; limit = None; as_json = False
i = 0
while i < len(args):
    a = args[i]
    if a == '--only' and i + 1 < len(args): only = args[i + 1]; i += 2
    elif a == '--limit' and i + 1 < len(args): limit = int(args[i + 1]); i += 2
    elif a == '--json': as_json = True; i += 1
    elif a in ('-h', '--help'): print(__doc__ if False else 'see header of verify.sh'); sys.exit(0)
    else: print(f'خيار مش معروف: {a}', file=sys.stderr); sys.exit(64)

TOKEN = os.environ.get('GITHUB_TOKEN') or os.environ.get('GH_TOKEN')
HDR = {'Accept': 'application/vnd.github+json', 'User-Agent': 'cci-verify',
       'X-GitHub-Api-Version': '2022-11-28'}
if TOKEN:
    HDR['Authorization'] = f'Bearer {TOKEN}'

def get(url):
    req = urllib.request.Request(url, headers=HDR)
    try:
        with urllib.request.urlopen(req, timeout=25) as r:
            return r.status, json.loads(r.read().decode()), dict(r.headers)
    except urllib.error.HTTPError as e:
        return e.code, None, dict(e.headers or {})
    except Exception as e:
        return -1, None, {'error': str(e)}

data = json.load(open('data/tools.json', encoding='utf-8'))
tools = data['tools']
if only:
    tools = [t for t in tools if t['category'].lower() == only.lower()]
if limit:
    tools = tools[:limit]

rows, mismatches, unknowns = [], 0, 0
for t in tools:
    repo = t['repo']
    st, r, hdr = get(f'https://api.github.com/repos/{repo}')
    if st != 200 or not r:
        unknowns += 1
        rows.append({'repo': repo, 'state': 'UNKNOWN', 'detail': f'repo http {st}' + (' (حد المعدل؟)' if st in (403, 429) else '')})
        continue
    diffs = []
    if r['archived'] != t['archived']:
        diffs.append(f"archived: البيانات={t['archived']} · GitHub={r['archived']}")
    st2, l, _ = get(f'https://api.github.com/repos/{repo}/license')
    new_file = l.get('path') if (st2 == 200 and l) else None
    if new_file != t['license_file']:
        diffs.append(f"license_file: البيانات={t['license_file']} · GitHub={new_file}")
    st3, cm, _ = get(f'https://api.github.com/repos/{repo}/commits?per_page=1')
    if st3 == 200 and cm:
        c = cm[0]['commit']
        new_lc = (c.get('committer') or c.get('author') or {}).get('date')
    else:
        new_lc = None
    if new_lc != t['last_commit']:
        diffs.append(f"last_commit: البيانات={t['last_commit']} · GitHub={new_lc}")
    if diffs:
        mismatches += 1
        rows.append({'repo': repo, 'state': 'MISMATCH', 'detail': ' | '.join(diffs)})
    else:
        rows.append({'repo': repo, 'state': 'OK', 'detail': ''})

summary = {'checked': len(rows), 'ok': len(rows) - mismatches - unknowns,
           'mismatch': mismatches, 'unknown': unknowns,
           'data_measured_at': data['measured_at'], 'checked_at': datetime.datetime.now(datetime.timezone.utc).isoformat().replace('+00:00', 'Z'),
           'authenticated': bool(TOKEN)}
if as_json:
    print(json.dumps({'summary': summary, 'rows': rows}, ensure_ascii=False, indent=1))
else:
    for r in rows:
        if r['state'] == 'OK':
            print(f"  OK        {r['repo']}")
        else:
            print(f"  {r['state']:9} {r['repo']}")
            if r['detail']:
                print(f"            {r['detail']}")
    print()
    print(f"اتفحص {summary['checked']} · مطابق {summary['ok']} · مختلف {summary['mismatch']} · مااتقاسش {summary['unknown']}")
    print(f"البيانات متقاسة في {summary['data_measured_at']} · التحقق اتعمل في {summary['checked_at']}")
    if not TOKEN:
        print('من غير توكن الحد ٦٠ طلب/ساعة — لو ظهرت UNKNOWN كتير جرّب: GITHUB_TOKEN=... ./verify.sh')

sys.exit(1 if mismatches else (2 if unknowns else 0))
PY
