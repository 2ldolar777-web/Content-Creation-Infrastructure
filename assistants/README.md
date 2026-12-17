# المساعدون — مستودعات مفتوحة نبني عليها

الطبقة اللي بيتركب منها أي مساعد ذكاء اصطناعي عندنا: إطار الوكلاء، بوابة الموديلات، الذاكرة، الواجهة، الصوت، والتقييم.

**تاريخ الفحص: ١٧ ديسمبر ٢٠٢٦.** كل صف في الجداول دي متحقَّق منه من GitHub API مباشرة: الرخصة (SPDX) واسم ملف الـ LICENSE، وتاريخ آخر كوميت على الفرع الافتراضي، والنجوم، واللغة الأساسية، وحالة الأرشيف، والرابط الرسمي.

شرط الإدراج: **المستودع مش مؤرشف، وآخر كوميت خلال ١٢ شهر**. الرخصة مسجّلة **كمعلومة** لكل مستودع، ومش شرط إدراج.

**العدد: ٣٩ مستودع في ٥ فئات.** التفصيل الكامل لكل مستودع (نجوم · لغة · ملف الرخصة · حالة الأرشيف) في **[CATALOG.md](CATALOG.md).**

## أطر الوكلاء وتشغيل الأدوات (tool calling)

| المستودع | بيعمل إيه | الرخصة | آخر نشاط | الرابط |
|---|---|---|---|---|
| `langchain-ai/langchain` | إطار عام لبناء وكلاء وسلاسل أدوات | MIT (LICENSE) | 2026-12-17 | https://github.com/langchain-ai/langchain |
| `langchain-ai/langgraph` | وكيل كرسم بياني حالات (state) قابل للاستئناف | MIT (LICENSE) | 2026-12-17 | https://github.com/langchain-ai/langgraph |
| `openai/openai-agents-python` | إطار وكلاء رسمي من OpenAI مع أدوات وتسليم بين وكلاء | MIT (LICENSE) | 2026-12-17 | https://github.com/openai/openai-agents-python |
| `google/adk-python` | إطار وكلاء من جوجل (ADK) بجلسات وأدوات | Apache-2.0 (LICENSE) | 2026-12-17 | https://github.com/google/adk-python |
| `crewAIInc/crewAI` | فرق وكلاء بأدوار ومهام متسلسلة | MIT (LICENSE) | 2026-12-17 | https://github.com/crewAIInc/crewAI |
| `pydantic/pydantic-ai` | وكلاء بمخرجات متحقَّق منها بأنواع Pydantic | MIT (LICENSE) | 2026-12-17 | https://github.com/pydantic/pydantic-ai |
| `huggingface/smolagents` | وكلاء خفيفون بكتابة كود كأداة | Apache-2.0 (LICENSE) | 2026-12-17 | https://github.com/huggingface/smolagents |
| `modelcontextprotocol/python-sdk` | SDK بايثون لبروتوكول MCP لتوصيل الأدوات | MIT (LICENSE) | 2026-12-17 | https://github.com/modelcontextprotocol/python-sdk |
| `BerriAI/litellm` | بوابة واحدة لكل مزودي الموديلات | MIT + شروط للمجلد enterprise (LICENSE) | 2026-12-17 | https://github.com/BerriAI/litellm |

## واجهات المساعد الجاهزة (chat UI)

| المستودع | بيعمل إيه | الرخصة | آخر نشاط | الرابط |
|---|---|---|---|---|
| `LibreChat-AI/LibreChat` | واجهة محادثة متعددة الموديلات بصلاحيات | MIT (LICENSE) | 2026-12-15 | https://github.com/LibreChat-AI/LibreChat |
| `open-webui/open-webui` | واجهة ويب كاملة لموديلات محلية أو API | غير متحقق — رخصة مخصصة (LICENSE) | 2026-12-17 | https://github.com/open-webui/open-webui |
| `lobehub/lobehub` | واجهة محادثة بتصميم قوي ودعم وكلاء | غير متحقق — رخصة مخصصة (LICENSE) | 2026-12-17 | https://github.com/lobehub/lobehub |
| `huggingface/chat-ui` | واجهة محادثة خفيفة (SvelteKit) | Apache-2.0 (LICENSE) | 2026-12-16 | https://github.com/huggingface/chat-ui |
| `assistant-ui/assistant-ui` | مكوّنات React لواجهة مساعد داخل تطبيق | MIT (LICENSE) | 2026-12-17 | https://github.com/assistant-ui/assistant-ui |
| `janhq/jan` | تطبيق سطح مكتب لمساعد محلي | Apache-2.0 حسب نص LICENSE (LICENSE) | 2026-11-18 | https://github.com/janhq/jan |

## الذاكرة والاسترجاع (memory / RAG)

| المستودع | بيعمل إيه | الرخصة | آخر نشاط | الرابط |
|---|---|---|---|---|
| `mem0ai/mem0` | ذاكرة طويلة للمساعد (تفضيلات وحقائق) | Apache-2.0 (LICENSE) | 2026-12-16 | https://github.com/mem0ai/mem0 |
| `letta-ai/letta` | وكلاء بحالة وذاكرة دائمة (MemGPT سابقًا) | Apache-2.0 (LICENSE) | 2026-10-18 | https://github.com/letta-ai/letta |
| `deepset-ai/haystack` | خطوط RAG جاهزة بمكوّنات قابلة للاستبدال | Apache-2.0 (LICENSE) | 2026-12-17 | https://github.com/deepset-ai/haystack |
| `infiniflow/ragflow` | منصة RAG كاملة بواجهة و OCR | Apache-2.0 (LICENSE) | 2026-12-17 | https://github.com/infiniflow/ragflow |
| `HKUDS/LightRAG` | RAG بالرسم المعرفي (كيانات وعلاقات) | MIT (LICENSE) | 2026-12-17 | https://github.com/HKUDS/LightRAG |
| `getzep/graphiti` | ذاكرة زمنية برسم معرفي للوكلاء | Apache-2.0 (LICENSE) | 2026-12-17 | https://github.com/getzep/graphiti |
| `qdrant/qdrant` | قاعدة متجهات سريعة للبحث بالتشابه | Apache-2.0 (LICENSE) | 2026-12-15 | https://github.com/qdrant/qdrant |
| `pgvector/pgvector` | إضافة بحث متجهي لـ PostgreSQL | PostgreSQL (LICENSE) | 2026-12-11 | https://github.com/pgvector/pgvector |

## الصوت: TTS · STT · VAD

| المستودع | بيعمل إيه | الرخصة | آخر نشاط | الرابط |
|---|---|---|---|---|
| `k2-fsa/sherpa-onnx` | TTS + تفريغ + VAD بدون إنترنت | Apache-2.0 (LICENSE) | 2026-12-17 | https://github.com/k2-fsa/sherpa-onnx |
| `OHF-Voice/piper1-gpl` | تحويل نص لصوت سريع محلي | GPL-3.0 (COPYING) | 2026-12-17 | https://github.com/OHF-Voice/piper1-gpl |
| `ggml-org/whisper.cpp` | تفريغ صوت لنص محلي بـ C++ | MIT (LICENSE) | 2026-12-11 | https://github.com/ggml-org/whisper.cpp |
| `SYSTRAN/faster-whisper` | تنفيذ أسرع لموديل Whisper | MIT (LICENSE) | 2026-12-17 | https://github.com/SYSTRAN/faster-whisper |
| `openai/whisper` | موديل التفريغ الأصلي من OpenAI | MIT (LICENSE) | 2026-08-31 | https://github.com/openai/whisper |
| `snakers4/silero-vad` | كشف نشاط صوتي (VAD) خفيف ودقيق | MIT (LICENSE) | 2026-11-26 | https://github.com/snakers4/silero-vad |
| `modelscope/FunASR` | مجموعة أدوات تعرّف على الكلام | MIT (LICENSE) | 2026-12-16 | https://github.com/modelscope/FunASR |
| `SWivid/F5-TTS` | تحويل نص لصوت بتقليد صوت من عينة | MIT (LICENSE) | 2026-12-08 | https://github.com/SWivid/F5-TTS |

## التقييم ومراقبة الوكلاء (evals & monitoring)

| المستودع | بيعمل إيه | الرخصة | آخر نشاط | الرابط |
|---|---|---|---|---|
| `promptfoo/promptfoo` | اختبار ومقارنة البرومبتات والموديلات | MIT (LICENSE) | 2026-12-17 | https://github.com/promptfoo/promptfoo |
| `confident-ai/deepeval` | تقييم الوكلاء و RAG بمقاييس جاهزة | Apache-2.0 (LICENSE.md) | 2026-12-15 | https://github.com/confident-ai/deepeval |
| `vibrantlabsai/ragas` | مقاييس تقييم RAG | Apache-2.0 (LICENSE) | 2026-11-14 | https://github.com/vibrantlabsai/ragas |
| `langfuse/langfuse` | تتبع المحادثات والتكلفة والتقييم | MIT + أجزاء enterprise (LICENSE) | 2026-12-17 | https://github.com/langfuse/langfuse |
| `Arize-ai/phoenix` | مراقبة وتقييم LLM بالتتبع | Elastic-2.0 (LICENSE) | 2026-12-17 | https://github.com/Arize-ai/phoenix |
| `comet-ml/opik` | تتبع وتقييم واختبار الوكلاء | Apache-2.0 (LICENSE) | 2026-12-17 | https://github.com/comet-ml/opik |
| `traceloop/openllmetry` | تتبع موحّد لاستدعاءات الموديلات | Apache-2.0 (LICENSE) | 2026-12-17 | https://github.com/traceloop/openllmetry |
| `UKGovernmentBEIS/inspect_ai` | إطار تقييم من معهد سلامة الذكاء الاصطناعي البريطاني | MIT (LICENSE) | 2026-12-17 | https://github.com/UKGovernmentBEIS/inspect_ai |

## إزاي بنركّبها مع بعض

```
المستخدم → الواجهة (chat UI) → بوابة الموديلات (litellm) → إطار الوكلاء (tools) → الذاكرة/الاسترجاع → الرد
                                                          ↕
                                                    الصوت (TTS/STT) والتقييم (evals) على الجانب
```

1. **الواجهة** تستقبل الرسالة (LibreChat أو open-webui أو مكوّنات assistant-ui جوه تطبيق).
2. **البوابة** توجّه الطلب للمزود المتاح (litellm: تبديل عند الفشل، وتتبع تكلفة).
3. **إطار الوكلاء** يقرر الأدوات ويشغّلها (langgraph للتدفقات اللي فيها حلقات، openai-agents لو الموديل من OpenAI، pydantic-ai لو المخرجات لازم تكون منظمة).
4. **الذاكرة** ترجّع السياق المفيد قبل الرد (mem0 للتفضيلات، pgvector/RAG للمستندات).
5. **الصوت** يحوّل الكلام لنص قبل الفهم، والنص لصوت بعد الرد (sherpa-onnx أو whisper.cpp + piper).
6. **التقييم** يقيس كل ده (promptfoo للبرومبتات، ragas/deepeval للاسترجاع، langfuse/phoenix للمراقبة).

## ملاحظات الرخصة (مسجّلة كمعلومة)

- **litellm / langfuse**: الأساس MIT، وأجزاء معينة (مجلدات enterprise) ليها شروط منفصلة — مسجّلة كمعلومة.
- **jan**: نص ملف LICENSE هو Apache-2.0، لكن GitHub ما بيعرّفوش تلقائيًا (SPDX غير مؤكد).
- **pgvector**: رخصة PostgreSQL (مش MIT/Apache، ومسجّلة زي ما هي).
- **gradle/actions**: MIT، مع مكوّن واحد مملوك (gradle-actions-caching) ليه ملف رخصة منفصل.
- **phoenix**: Elastic License 2.0.
- **open-webui / lobehub**: رخصة مخصصة — مسجّلة «غير متحقق» لحد ما تتقرأ بالكامل قبل أي استخدام تجاري.

## مستودعات اتشالت (وسبب الاستبعاد)

اللي مش مؤرشف ومصان مااتشالش. دول الوحيدين اللي اتشالوا، والسبب إنهم مؤرشفين أو آخر كوميت أقدم من ١٢ شهر:

| المستودع | السبب |
|---|---|
| `microsoft/autogen` | مؤرشف على GitHub |
| `Chainlit/chainlit` | مؤرشف على GitHub |
| `hexgrad/kokoro` | آخر كوميت 2025-08-06 |
| `Vaibhavs10/insanely-fast-whisper` | آخر كوميت 2024-05-27 |
| `myshell-ai/OpenVoice` | آخر كوميت 2025-04-19 |
| `nari-labs/dia` | آخر كوميت 2025-11-19 |

مفيش أي مستودع اتشال بسبب نوع الرخصة.

## قواعد

- مفيش أي سر أو توكن في أي ملف هنا.
- مفيش تشغيل ولا تثبيت لأي أداة من هنا — الكتالوج توثيق واختيار بس.
- أي إضافة جديدة لازم تعدّي نفس الفحص (GitHub API) وتتكتب بنفس الأعمدة.
