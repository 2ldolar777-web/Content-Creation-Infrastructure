# أندرويد — مساعدون وبناء تطبيقات

كل اللي محتاجينه عشان مساعد يشتغل على أندرويد (موديل على الجهاز أو مفتاح المستخدم)، وكمان بناء التطبيق نفسه: قوالب Compose، بناء APK في CI، والتوقيع.

**تاريخ الفحص: ١٧ ديسمبر ٢٠٢٦.** كل صف في الجداول دي متحقَّق منه من GitHub API مباشرة: الرخصة (SPDX) واسم ملف الـ LICENSE، وتاريخ آخر كوميت على الفرع الافتراضي، والنجوم، واللغة الأساسية، وحالة الأرشيف، والرابط الرسمي.

شرط الإدراج: **المستودع مش مؤرشف، وآخر كوميت خلال ١٢ شهر**. الرخصة مسجّلة **كمعلومة** لكل مستودع، ومش شرط إدراج.

**العدد: ١٥ مستودع في فئتين.** التفصيل الكامل في **[CATALOG.md](CATALOG.md).**

## مساعدون على أندرويد (on-device / BYO-key)

| المستودع | بيعمل إيه | الرخصة | آخر نشاط | الرابط |
|---|---|---|---|---|
| `google-ai-edge/gallery` | تطبيق جوجل لتشغيل موديلات على الجهاز | Apache-2.0 (LICENSE) | 2026-12-17 | https://github.com/google-ai-edge/gallery |
| `a-ghorbani/pocketpal-ai` | مساعد محلي على أندرويد بموديلات GGUF | MIT (LICENSE) | 2026-12-15 | https://github.com/a-ghorbani/pocketpal-ai |
| `Vali-98/ChatterUI` | واجهة محادثة أندرويد بمفتاح المستخدم | AGPL-3.0 (LICENSE) | 2026-12-04 | https://github.com/Vali-98/ChatterUI |
| `alibaba/MNN` | محرك استدلال خفيف على الموبايل (MNN-LLM) | Apache-2.0 (LICENSE.txt) | 2026-12-17 | https://github.com/alibaba/MNN |
| `mlc-ai/mlc-llm` | تشغيل LLM على الأجهزة بمحرك TVM | Apache-2.0 (LICENSE) | 2026-12-12 | https://github.com/mlc-ai/mlc-llm |
| `google-ai-edge/LiteRT-LM` | محرك جوجل لتشغيل LLM على الأجهزة | Apache-2.0 (LICENSE) | 2026-12-17 | https://github.com/google-ai-edge/LiteRT-LM |
| `ggml-org/llama.cpp` | محرك GGUF لتشغيل الموديلات على CPU والموبايل | MIT (LICENSE) | 2026-12-17 | https://github.com/ggml-org/llama.cpp |

## بناء تطبيقات أندرويد: قوالب Compose · APK في CI · توقيع

| المستودع | بيعمل إيه | الرخصة | آخر نشاط | الرابط |
|---|---|---|---|---|
| `android/nowinandroid` | تطبيق مرجعي من جوجل بـ Compose وبنية حديثة | Apache-2.0 (LICENSE) | 2026-10-20 | https://github.com/android/nowinandroid |
| `android/compose-samples` | أمثلة رسمية لـ Jetpack Compose | Apache-2.0 (LICENSE) | 2026-12-04 | https://github.com/android/compose-samples |
| `JetBrains/compose-multiplatform` | Compose متعدد المنصات | Apache-2.0 (LICENSE.txt) | 2026-12-17 | https://github.com/JetBrains/compose-multiplatform |
| `gradle/actions` | إجراءات GitHub لبناء Gradle | MIT + مكوّن مملوك (LICENSE) | 2026-12-11 | https://github.com/gradle/actions |
| `actions/setup-java` | تجهيز Java في GitHub Actions | MIT (LICENSE) | 2026-12-10 | https://github.com/actions/setup-java |
| `android-actions/setup-android` | تجهيز Android SDK في CI | MIT (LICENSE) | 2026-09-17 | https://github.com/android-actions/setup-android |
| `r0adkll/sign-android-release` | توقيع APK في CI | MIT (LICENSE) | 2026-05-20 | https://github.com/r0adkll/sign-android-release |
| `ReactiveCircus/android-emulator-runner` | تشغيل محاكي أندرويد في CI | Apache-2.0 (LICENSE) | 2026-12-16 | https://github.com/ReactiveCircus/android-emulator-runner |

## مسار بناء الـ APK من أول مرة

```
كود Compose (قالب من nowinandroid/compose-samples)
        ↓  push
GitHub Actions: setup-java → setup-android → gradle/actions (build + cache)
        ↓
توقيع (sign-android-release + keystore في Secrets)
        ↓
اختبار على محاكي (android-emulator-runner) → APK جاهز
```

المفتاح (keystore) بيتحفظ في GitHub Secrets بس — مش في المستودع ولا في أي ملف هنا.

## ملاحظات الرخصة (مسجّلة كمعلومة)

- **gradle/actions**: MIT، مع مكوّن واحد مملوك (gradle-actions-caching) ليه ملف رخصة منفصل.
- **ChatterUI**: AGPL-3.0 — لو هنبني عليه توزيع، نقرأ شروطها الأول.

## مستودعات اتشالت (وسبب الاستبعاد)

| المستودع | السبب |
|---|---|
| `android/architecture-templates` | آخر كوميت 2024-12-12 |
| `android/architecture-samples` | آخر كوميت 2025-07-17 |

مفيش أي مستودع اتشال بسبب نوع الرخصة.

## قواعد

- مفيش أي سر أو توكن في أي ملف هنا (لا keystore، لا مفاتيح).
- مفيش تشغيل ولا تثبيت لأي أداة من هنا — توثيق واختيار بس.
