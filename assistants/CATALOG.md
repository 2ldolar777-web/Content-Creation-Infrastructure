# الكتالوج التفصيلي — المساعدون

كل مستودع هنا اتفحص بنفسي، والتفصيل تحت كل فئة: الأرقام، الرخصة وملفها، تاريخ آخر كوميت، وحالة الأرشيف، وبعدها إيه اللي بنستخدمه منه بالظبط وإزاي.

**قراءة يوم ١٧ ديسمبر ٢٠٢٦** من GitHub API مباشرة لكل مستودع: `GET /repos/{owner}/{repo}` (النجوم · اللغة · الرخصة · حالة الأرشيف · الفرع الافتراضي)، `GET /repos/{owner}/{repo}/license` (اسم ملف الرخصة)، و`GET /repos/{owner}/{repo}/commits?per_page=1` (تاريخ آخر كوميت على الفرع الافتراضي).

النجوم والأرقام دي صورة يوم الفحص؛ التاريخ في العمود بيتحدث لما نعيد الفحص بنفس الطريقة.

## أطر الوكلاء وتشغيل الأدوات (tool calling)

| المستودع | ⭐ | اللغة | الرخصة (SPDX · ملف) | آخر كوميت | مؤرشف |
|---|---|---|---|---|---|
| [langchain-ai/langchain](https://github.com/langchain-ai/langchain) | 150,911 | Python | MIT (LICENSE) | 2026-12-17 | لا |
| [langchain-ai/langgraph](https://github.com/langchain-ai/langgraph) | 46,455 | Python | MIT (LICENSE) | 2026-12-17 | لا |
| [openai/openai-agents-python](https://github.com/openai/openai-agents-python) | 31,325 | Python | MIT (LICENSE) | 2026-12-17 | لا |
| [google/adk-python](https://github.com/google/adk-python) | 22,699 | Python | Apache-2.0 (LICENSE) | 2026-12-17 | لا |
| [crewAIInc/crewAI](https://github.com/crewAIInc/crewAI) | 61,993 | Python | MIT (LICENSE) | 2026-12-17 | لا |
| [pydantic/pydantic-ai](https://github.com/pydantic/pydantic-ai) | 21,754 | Python | MIT (LICENSE) | 2026-12-17 | لا |
| [huggingface/smolagents](https://github.com/huggingface/smolagents) | 30,871 | Python | Apache-2.0 (LICENSE) | 2026-12-17 | لا |
| [modelcontextprotocol/python-sdk](https://github.com/modelcontextprotocol/python-sdk) | 25,188 | Python | MIT (LICENSE) | 2026-12-17 | لا |
| [BerriAI/litellm](https://github.com/BerriAI/litellm) | 65,227 | Python | MIT + شروط للمجلد enterprise (LICENSE) | 2026-12-17 | لا |

**إيه اللي نستخدمه منه بالظبط**

- **`langchain-ai/langchain`** — الطبقة اللي نربط بيها الموديل والأدوات والمستندات في مساعد واحد. نستخدم منه: سلاسل الاستدعاء، تحميل وتقطيع المستندات، وأدوات جاهزة للبحث.
- **`langchain-ai/langgraph`** — للتدفقات اللي فيها قرارات وحلقات: بحث → كتابة → مراجعة → إعادة. الحالة بتتخزن، فالوكيل يقدر يوقف ويكمل من نفس المكان.
- **`openai/openai-agents-python`** — لو الموديل OpenAI أو أي مزود متوافق: تعريف الأدوات وتسليم الشغل بين وكلاء متخصصين بأقل كود.
- **`google/adk-python`** — لو هنستخدم Gemini: جلسات وذاكرة وأدوات جاهزة، مع مسار نشر على Cloud Run.
- **`crewAIInc/crewAI`** — للمهام اللي بتتقسم أدوار (باحث / كاتب / مراجع) بسرعة. مناسب لخط إنتاج المحتوى عندنا.
- **`pydantic/pydantic-ai`** — لما الرد لازم يكون JSON منظم متحقَّق منه (قرارات، بيانات، طلبات) — بيقلل الردود غير الصالحة.
- **`huggingface/smolagents`** — للموديلات الصغيرة والمحلية: الوكيل يكتب كود Python وينفذه. مفيد في الحساب وتشغيل الملفات.
- **`modelcontextprotocol/python-sdk`** — نعرّف أدوات المساعد مرة واحدة بالبروتوكول، وتشتغل مع أي عميل بيدعم MCP بدل ربط خاص لكل واجهة.
- **`BerriAI/litellm`** — طبقة التوجيه: مفتاح واحد لعدة مزودين، تتبع التكلفة، وتبديل المزود عند الفشل — دي أساس التشغيل بصفر تكلفة (fallback بين المزودين المجانيين).

## واجهات المساعد الجاهزة (chat UI)

| المستودع | ⭐ | اللغة | الرخصة (SPDX · ملف) | آخر كوميت | مؤرشف |
|---|---|---|---|---|---|
| [LibreChat-AI/LibreChat](https://github.com/LibreChat-AI/LibreChat) | 48,324 | TypeScript | MIT (LICENSE) | 2026-12-15 | لا |
| [open-webui/open-webui](https://github.com/open-webui/open-webui) | 161,360 | Svelte | غير متحقق — رخصة مخصصة (LICENSE) | 2026-12-17 | لا |
| [lobehub/lobehub](https://github.com/lobehub/lobehub) | 86,735 | TypeScript | غير متحقق — رخصة مخصصة (LICENSE) | 2026-12-17 | لا |
| [huggingface/chat-ui](https://github.com/huggingface/chat-ui) | 11,078 | TypeScript | Apache-2.0 (LICENSE) | 2026-12-16 | لا |
| [assistant-ui/assistant-ui](https://github.com/assistant-ui/assistant-ui) | 13,673 | TypeScript | MIT (LICENSE) | 2026-12-17 | لا |
| [janhq/jan](https://github.com/janhq/jan) | 46,710 | Rust | Apache-2.0 حسب نص LICENSE (LICENSE) | 2026-11-18 | لا |

**إيه اللي نستخدمه منه بالظبط**

- **`LibreChat-AI/LibreChat`** — الواجهة الجاهزة لمساعد داخلي: محادثات، أدوات، ملفات، مستخدمون وصلاحيات. المستودع اتنقل من danny-avila/LibreChat لـ LibreChat-AI/LibreChat.
- **`open-webui/open-webui`** — أسرع طريق لواجهة شبه ChatGPT فوق Ollama أو أي API، وفيها استرجاع مستندات مدمج.
- **`lobehub/lobehub`** — لو أولوية الشكل والتجربة. المستودع اتنقل من lobehub/lobe-chat لـ lobehub/lobehub والفرع الافتراضي canary.
- **`huggingface/chat-ui`** — قالب بسيط وسريع نبدأ منه لو عايزين تحكم كامل في شكل الواجهة.
- **`assistant-ui/assistant-ui`** — لو الشات هيتحط جوه موقع أو لوحة تحكم React: مكوّنات رسائل وإدخال وستريمنج بدل بناء من الصفر.
- **`janhq/jan`** — مرجع قوي لتجربة مساعد يعمل على الجهاز: تحميل موديل، محادثة، بلا إنترنت.

## الذاكرة والاسترجاع (memory / RAG)

| المستودع | ⭐ | اللغة | الرخصة (SPDX · ملف) | آخر كوميت | مؤرشف |
|---|---|---|---|---|---|
| [mem0ai/mem0](https://github.com/mem0ai/mem0) | 70,640 | Python | Apache-2.0 (LICENSE) | 2026-12-16 | لا |
| [letta-ai/letta](https://github.com/letta-ai/letta) | 25,759 | غير محدد | Apache-2.0 (LICENSE) | 2026-10-18 | لا |
| [deepset-ai/haystack](https://github.com/deepset-ai/haystack) | 27,259 | Python | Apache-2.0 (LICENSE) | 2026-12-17 | لا |
| [infiniflow/ragflow](https://github.com/infiniflow/ragflow) | 95,643 | Go | Apache-2.0 (LICENSE) | 2026-12-17 | لا |
| [HKUDS/LightRAG](https://github.com/HKUDS/LightRAG) | 41,218 | Python | MIT (LICENSE) | 2026-12-17 | لا |
| [getzep/graphiti](https://github.com/getzep/graphiti) | 33,641 | Python | Apache-2.0 (LICENSE) | 2026-12-17 | لا |
| [qdrant/qdrant](https://github.com/qdrant/qdrant) | 36,072 | Rust | Apache-2.0 (LICENSE) | 2026-12-15 | لا |
| [pgvector/pgvector](https://github.com/pgvector/pgvector) | 24,052 | C | PostgreSQL (LICENSE) | 2026-12-11 | لا |

**إيه اللي نستخدمه منه بالظبط**

- **`mem0ai/mem0`** — نحفظ بيه ما يخص المستخدم بين الجلسات ونسترجعها قبل الرد: الاسم، التفضيلات، القرارات السابقة.
- **`letta-ai/letta`** — مرجع لتصميم ذاكرة هرمية: نواة صغيرة + أرشيف يُستدعى عند الحاجة. نستخدم أفكاره أو نشغّله كخدمة.
- **`deepset-ai/haystack`** — لو عايزين RAG منظم: مستندات → تقطيع → فهرسة → إجابة بمصادر، وكل مكوّن يتستبدل بسهولة.
- **`infiniflow/ragflow`** — لو المستندات كتير (PDF وصور): استخراج وتقطيع وفهرسة وواجهة بحث جاهزة.
- **`HKUDS/LightRAG`** — للأسئلة اللي محتاجة ربط معلومات من مستندات مختلفة، بدل التقطيع الأعمى.
- **`getzep/graphiti`** — لما يهمنا إمتى حصلت المعلومة وإمتى اتغيرت — مناسب لملفات العملاء وسجل القرارات.
- **`qdrant/qdrant`** — لو الاسترجاع أكبر من ذاكرة الجهاز: نشغّلها كخدمة ونستعلم منها. متاحة Docker.
- **`pgvector/pgvector`** — أفضل خيار عندنا: نفس قاعدة Postgres (Supabase) + عمود متجه = بحث دلالي من غير خدمة زيادة.

## الصوت: TTS · STT · VAD

| المستودع | ⭐ | اللغة | الرخصة (SPDX · ملف) | آخر كوميت | مؤرشف |
|---|---|---|---|---|---|
| [k2-fsa/sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx) | 16,692 | C++ | Apache-2.0 (LICENSE) | 2026-12-17 | لا |
| [OHF-Voice/piper1-gpl](https://github.com/OHF-Voice/piper1-gpl) | 6,656 | C++ | GPL-3.0 (COPYING) | 2026-12-17 | لا |
| [ggml-org/whisper.cpp](https://github.com/ggml-org/whisper.cpp) | 56,205 | C++ | MIT (LICENSE) | 2026-12-11 | لا |
| [SYSTRAN/faster-whisper](https://github.com/SYSTRAN/faster-whisper) | 27,573 | Python | MIT (LICENSE) | 2026-12-17 | لا |
| [openai/whisper](https://github.com/openai/whisper) | 114,988 | Python | MIT (LICENSE) | 2026-08-31 | لا |
| [snakers4/silero-vad](https://github.com/snakers4/silero-vad) | 10,923 | Python | MIT (LICENSE) | 2026-11-26 | لا |
| [modelscope/FunASR](https://github.com/modelscope/FunASR) | 21,335 | Python | MIT (LICENSE) | 2026-12-16 | لا |
| [SWivid/F5-TTS](https://github.com/SWivid/F5-TTS) | 15,772 | Python | MIT (LICENSE) | 2026-12-08 | لا |

**إيه اللي نستخدمه منه بالظبط**

- **`k2-fsa/sherpa-onnx`** — العمود الفقري للصوت على الجهاز: تفريغ كلام، تحويل نص لصوت، وكشف نشاط صوتي، مع أمثلة أندرويد جاهزة.
- **`OHF-Voice/piper1-gpl`** — لصوت عربي/إنجليزي سريع على CPU. النماذج الصوتية بتتحمل منفصلة عن الكود.
- **`ggml-org/whisper.cpp`** — تفريغ سريع على السيرفر أو الجهاز بدون GPU، ويدعم أندرويد عبر NDK.
- **`SYSTRAN/faster-whisper`** — لو التفريغ على سيرفر: نفس جودة Whisper بسرعة أعلى وكومة أقل.
- **`openai/whisper`** — المرجع للجودة والمقارنة، وأوزانه هي اللي بنشغّلها بـ faster-whisper أو whisper.cpp.
- **`snakers4/silero-vad`** — نحطه قبل التفريغ: يقطع الصمت ويحدد المقاطع، فالتفريغ يبقى أسرع وأرخص.
- **`modelscope/FunASR`** — لو محتاجين دقة أعلى في التفريغ أو كشف اللغة والمتحدث.
- **`SWivid/F5-TTS`** — لأصوات مخصصة بجودة عالية. يحتاج GPU للتجربة السريعة.

## التقييم ومراقبة الوكلاء (evals & monitoring)

| المستودع | ⭐ | اللغة | الرخصة (SPDX · ملف) | آخر كوميت | مؤرشف |
|---|---|---|---|---|---|
| [promptfoo/promptfoo](https://github.com/promptfoo/promptfoo) | 28,552 | TypeScript | MIT (LICENSE) | 2026-12-17 | لا |
| [confident-ai/deepeval](https://github.com/confident-ai/deepeval) | 20,306 | Python | Apache-2.0 (LICENSE.md) | 2026-12-15 | لا |
| [vibrantlabsai/ragas](https://github.com/vibrantlabsai/ragas) | 16,625 | Python | Apache-2.0 (LICENSE) | 2026-11-14 | لا |
| [langfuse/langfuse](https://github.com/langfuse/langfuse) | 38,763 | TypeScript | MIT + أجزاء enterprise (LICENSE) | 2026-12-17 | لا |
| [Arize-ai/phoenix](https://github.com/Arize-ai/phoenix) | 12,700 | Python | Elastic-2.0 (LICENSE) | 2026-12-17 | لا |
| [comet-ml/opik](https://github.com/comet-ml/opik) | 23,653 | Java | Apache-2.0 (LICENSE) | 2026-12-17 | لا |
| [traceloop/openllmetry](https://github.com/traceloop/openllmetry) | 7,583 | Python | Apache-2.0 (LICENSE) | 2026-12-17 | لا |
| [UKGovernmentBEIS/inspect_ai](https://github.com/UKGovernmentBEIS/inspect_ai) | 3,562 | Python | MIT (LICENSE) | 2026-12-17 | لا |

**إيه اللي نستخدمه منه بالظبط**

- **`promptfoo/promptfoo`** — تقييم آلي بحالات اختبار، مقارنة مزودين، وكشف الانحدار قبل أي نشر.
- **`confident-ai/deepeval`** — قياس دقة الاسترجاع وصحة الإجابة، وربط التقييم بالاختبارات الآلية.
- **`vibrantlabsai/ragas`** — لقياس جودة الاسترجاع والتوليد على بياناتنا. المستودع اتنقل من explodinggradients/ragas لـ vibrantlabsai/ragas.
- **`langfuse/langfuse`** — مراقبة كل استدعاء: المدخلات والمخرجات والزمن والتكلفة، مع تقييم بشري. مجاني عند تشغيله على سيرفرنا.
- **`Arize-ai/phoenix`** — لو عايزين تتبع محلي بدون سحابة: يشتغل في Docker ويعرض التتبع في واجهة.
- **`comet-ml/opik`** — فيه تجارب ومقارنة إصدارات البرومبت وتقييم آلي، ومجاني self-hosted.
- **`traceloop/openllmetry`** — نضيفه في الكود فترسل كل استدعاءات الموديل لأي واجهة مراقبة (Phoenix أو Langfuse).
- **`UKGovernmentBEIS/inspect_ai`** — لتقييمات منظمة بمقاييس وسجلات كاملة، لما نحتاج قياس صارم ومقارنة عادلة.

## إزاي نعيد الفحص (نفس الطريقة)

```bash
for R in owner/repo; do
  curl -s -H "Authorization: Bearer $GITHUB_TOKEN" https://api.github.com/repos/$R \
    | jq '{full_name,stargazers_count,language,license,archived,default_branch}'
  curl -s -H "Authorization: Bearer $GITHUB_TOKEN" https://api.github.com/repos/$R/license | jq '{path,license}'
  curl -s -H "Authorization: Bearer $GITHUB_TOKEN" "https://api.github.com/repos/$R/commits?per_page=1" \
    | jq '.[0].commit.committer.date'
done
```

التوكن بيتقرأ من متغير بيئة وقت التشغيل — **مفيش توكن مكتوب في أي ملف في المستودع**.

راجع الجدول المختصر في **[README.md](README.md)**.
