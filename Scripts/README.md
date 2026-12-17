# Scripts — الأفكار والبحث والسكريبت

هنا بتبدأ كل حاجة: الفكرة، المصادر، والسكريبت. القاعدة الذهبية: **السكريبت بيتكتب من بحث، مش من الذاكرة.**

## سكربتات جاهزة في المجلد ده

| السكربت | بيعمل إيه | محتاج إيه |
|---|---|---|
| `script_outline.py` | يجمع فكرة + مادة بحثية في مخطط سكريبت Markdown بتوقيت لكل جزء | Python 3 بس — مفيش أي مكتبة |
| `yt_transcript.sh` | يسحب نص (transcript) من رابط يوتيوب ويطلّعه `.txt` نضيف | yt-dlp (أو youtube-transcript-api) |

```bash
python3 Scripts/script_outline.py --idea "فكرة الفيديو" --research research/ --minutes 6
bash Scripts/yt_transcript.sh "https://www.youtube.com/watch?v=XXXX" ar,en research
```

كل سكربت فيه `--help` عربي: `bash Scripts/yt_transcript.sh --help`.


## الأدوات

### 1) gpt-researcher — بحث عميق وتقرير بمصادر
بياخد سؤال، يدور على الويب، ويرجع تقرير مكتوب بمصادره.
```bash
pip install gpt-researcher
```
بيشتغل بمفتاح مزوّد LLM. لو عايز صفر تكلفة: شغّل موديل محلي بـ Ollama ووجّه الأداة عليه.

### 2) storm — مقال/تقرير طويل من بحث
بيولّد مقال منظم بمراجع.
```bash
pip install knowledge-storm
python examples/storm_examples/run_storm_wiki_gpt.py
```

### 3) ollama — موديل LLM محلي (قلب صفر التكلفة)
```bash
# تثبيت من https://ollama.com ثم:
ollama pull llama3.1
ollama run llama3.1
```
بيشتغل على جهازك بدون إنترنت وبدون أي مفتاح. أي أداة تانية بتقدر تكلّمه على `http://localhost:11434`.

### 4) youtube-transcript-api — نص فيديو يوتيوب للبحث
```bash
pip install youtube-transcript-api
python -c "from youtube_transcript_api import YouTubeTranscriptApi as A; print(A().fetch('VIDEO_ID').to_raw_data()[:2])"
```
للبحث في محتوى من حقك أو مسموح بيه فقط.

### 5) markitdown — تحويل أي مستند لـ Markdown
```bash
pip install 'markitdown[all]'
markitdown report.pdf > report.md
```

### 6) unstructured — تقطيع المستندات لمقاطع
```bash
pip install 'unstructured[all-docs]'
```
بيستخدم لما المستند كبير وعايز تدوّر جواه بمقاطع.

## الترتيب اللي بنشتغل بيه

1. `02_research_and_fetch.sh` في `templates/` بيجهّز مجلد بحث ويحوّل كل مصدر لـ Markdown.
2. تسأل gpt-researcher أو Ollama سؤال الفيديو، وتحط الملخص في ملف البحث.
3. تملأ `01_script_outline.md` بالسكريبت (مقدمة/نقاط/خاتمة/وقت تقريبي).
4. تطلع من القالب ده ملف `script.txt` — وده اللي بيدخل على مرحلة الصوت.

## ملاحظات
- كل أداة هنا محتاجة إنترنت إلا Ollama.
- مفيش أي مفتاح مدفوع مطلوب. لو أداة عرضت مزوّد مدفوع، استخدم Ollama بدالها.
