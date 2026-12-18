# Scripts — الأفكار والبحث والسكريبت

هنا بتبدأ كل حاجة: الفكرة، المصادر، والسكريبت. القاعدة الذهبية: **السكريبت بيتكتب من بحث، مش من الذاكرة.**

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

<!-- BEGIN GENERATED:table -->

## كل أدوات المجلد (مولّد من `data/tools.json`)

**١٨ أداة** — كلها مقيسة من GitHub API في `2026-12-17T20:19:37Z`.

| الأداة | بتعمل إيه | الرخصة · ملفها | آخر كوميت (حتى `verified_at`) | ★ |
|---|---|---|---|---|
| [gpt-researcher](https://github.com/assafelovic/gpt-researcher) | بحث عميق على الويب ويرجّع تقرير بمصادره | `Apache-2.0` · `LICENSE` | 2026-12-16 | 31217 |
| [ollama](https://github.com/ollama/ollama) | تشغيل موديلات LLM محليًا بدون مفتاح ولا إنترنت | `MIT` · `LICENSE` | 2026-12-17 | 190511 |
| [youtube-transcript-api](https://github.com/jdepoix/youtube-transcript-api) | سحب نص فيديو يوتيوب للبحث فيه | `MIT` · `LICENSE` | 2026-12-03 | 8727 |
| [markitdown](https://github.com/microsoft/markitdown) | تحويل PDF/Word/Excel لـMarkdown | `MIT` · `LICENSE` | 2026-12-14 | 202480 |
| [unstructured](https://github.com/Unstructured-IO/unstructured) | تقطيع المستندات لمقاطع قابلة للبحث | `Apache-2.0` · `LICENSE.md` | 2026-12-15 | 15984 |
| [crawl4ai](https://github.com/unclecode/crawl4ai) | زحف صفحة ويب ويرجّع Markdown جاهز للموديل | `Apache-2.0` · `LICENSE` | 2026-12-14 | 89115 |
| [firecrawl](https://github.com/firecrawl/firecrawl) | زحف ويب واستخراج بيانات منظمة | `AGPL-3.0` · `LICENSE` | 2026-12-17 | 221374 |
| [trafilatura](https://github.com/adbar/trafilatura) | استخراج نص المقال من صفحة ويب | `Apache-2.0` · `LICENSE` | 2026-12-15 | 7349 |
| [searxng](https://github.com/searxng/searxng) | محرك بحث تجمّعه وتشغّله بنفسك | `AGPL-3.0` · `LICENSE` | 2026-12-16 | 40607 |
| [litellm](https://github.com/BerriAI/litellm) | واجهة واحدة لكل مزوّدي الموديلات | ملف رخصة موجود · معرّف SPDX غير متحقق · `LICENSE` (Portions of this software are licensed as follows:) | 2026-12-17 | 65230 |
| [crewAI](https://github.com/crewAIInc/crewAI) | تنسيق فريق وكلاء على مهمة واحدة | `MIT` · `LICENSE` | 2026-12-17 | 61993 |
| [docling](https://github.com/docling-project/docling) | تحويل PDF ومستندات لبنية منظمة | `MIT` · `LICENSE` | 2026-12-16 | 72112 |
| [langchain](https://github.com/langchain-ai/langchain) | بناء سلاسل أدوات وموديلات | `MIT` · `LICENSE` | 2026-12-17 | 150911 |
| [llama_index](https://github.com/run-llama/llama_index) | فهرسة مستندات والبحث جواها | `MIT` · `LICENSE` | 2026-12-16 | 53285 |
| [open-webui](https://github.com/open-webui/open-webui) | واجهة ويب للموديلات المحلية | ملف رخصة موجود · معرّف SPDX غير متحقق · `LICENSE` (Open WebUI License) | 2026-12-17 | 161361 |
| [gradio](https://github.com/gradio-app/gradio) | واجهة سريعة لأداة بايثون | `Apache-2.0` · `LICENSE` | 2026-12-15 | 44333 |
| [streamlit](https://github.com/streamlit/streamlit) | لوحة أو واجهة بيانات ببايثون | `Apache-2.0` · `LICENSE` | 2026-12-17 | 46810 |
| [reader](https://github.com/jina-ai/reader) | تحويل أي رابط لنص نظيف | `Apache-2.0` · `LICENSE` | 2026-12-01 | 12337 |

الأرقام فوق مقيسة من GitHub API، ومفيش رقم مكتوب بإيد. للتحقق: `bash verify.sh --only Scripts`.

<!-- END GENERATED:table -->
