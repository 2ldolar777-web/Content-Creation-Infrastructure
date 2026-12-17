# الكتالوج التفصيلي — أندرويد

مساعدون يعملون على الجهاز أو بمفتاح المستخدم، وأدوات بناء وتوقيع التطبيق نفسه.

**قراءة يوم ١٧ ديسمبر ٢٠٢٦** من GitHub API مباشرة لكل مستودع: `GET /repos/{owner}/{repo}` (النجوم · اللغة · الرخصة · حالة الأرشيف · الفرع الافتراضي)، `GET /repos/{owner}/{repo}/license` (اسم ملف الرخصة)، و`GET /repos/{owner}/{repo}/commits?per_page=1` (تاريخ آخر كوميت على الفرع الافتراضي).

النجوم والأرقام دي صورة يوم الفحص؛ التاريخ في العمود بيتحدث لما نعيد الفحص بنفس الطريقة.

## مساعدون على أندرويد (on-device / BYO-key)

| المستودع | ⭐ | اللغة | الرخصة (SPDX · ملف) | آخر كوميت | مؤرشف |
|---|---|---|---|---|---|
| [google-ai-edge/gallery](https://github.com/google-ai-edge/gallery) | 25,771 | Kotlin | Apache-2.0 (LICENSE) | 2026-12-17 | لا |
| [a-ghorbani/pocketpal-ai](https://github.com/a-ghorbani/pocketpal-ai) | 10,472 | TypeScript | MIT (LICENSE) | 2026-12-15 | لا |
| [Vali-98/ChatterUI](https://github.com/Vali-98/ChatterUI) | 3,047 | TypeScript | AGPL-3.0 (LICENSE) | 2026-12-04 | لا |
| [alibaba/MNN](https://github.com/alibaba/MNN) | 16,803 | C++ | Apache-2.0 (LICENSE.txt) | 2026-12-17 | لا |
| [mlc-ai/mlc-llm](https://github.com/mlc-ai/mlc-llm) | 23,489 | Python | Apache-2.0 (LICENSE) | 2026-12-12 | لا |
| [google-ai-edge/LiteRT-LM](https://github.com/google-ai-edge/LiteRT-LM) | 7,127 | C++ | Apache-2.0 (LICENSE) | 2026-12-17 | لا |
| [ggml-org/llama.cpp](https://github.com/ggml-org/llama.cpp) | 139,575 | C++ | MIT (LICENSE) | 2026-12-17 | لا |

**إيه اللي نستخدمه منه بالظبط**

- **`google-ai-edge/gallery`** — مرجع Android رسمي: تحميل موديل محلي وتشغيله بلا إنترنت مع واجهة تجربة. Kotlin.
- **`a-ghorbani/pocketpal-ai`** — أقرب مرجع لتطبيق مساعد جيب: تحميل موديل، محادثة أوفلاين، React Native.
- **`Vali-98/ChatterUI`** — مرجع لتطبيق يتصل بمزود خارجي بمفتاح المستخدم، مع إعدادات متقدمة لكل مزود.
- **`alibaba/MNN`** — لو هنشغل موديل على الجهاز بأداء عالي: المحرك فيه تطبيق أندرويد جاهز للتجربة.
- **`mlc-ai/mlc-llm`** — لبناء APK فيه موديل مدمج يعمل بلا إنترنت نهائيًا.
- **`google-ai-edge/LiteRT-LM`** — مسار جوجل الحديث لتشغيل Gemma محليًا على أندرويد.
- **`ggml-org/llama.cpp`** — المحرك اللي بيشغّل موديلات GGUF على أندرويد، وفيه مجلد أمثلة llama.android.

## بناء تطبيقات أندرويد: قوالب Compose · APK في CI · توقيع

| المستودع | ⭐ | اللغة | الرخصة (SPDX · ملف) | آخر كوميت | مؤرشف |
|---|---|---|---|---|---|
| [android/nowinandroid](https://github.com/android/nowinandroid) | 22,213 | Kotlin | Apache-2.0 (LICENSE) | 2026-10-20 | لا |
| [android/compose-samples](https://github.com/android/compose-samples) | 23,613 | Kotlin | Apache-2.0 (LICENSE) | 2026-12-04 | لا |
| [JetBrains/compose-multiplatform](https://github.com/JetBrains/compose-multiplatform) | 19,532 | Kotlin | Apache-2.0 (LICENSE.txt) | 2026-12-17 | لا |
| [gradle/actions](https://github.com/gradle/actions) | 356 | TypeScript | MIT + مكوّن مملوك (LICENSE) | 2026-12-11 | لا |
| [actions/setup-java](https://github.com/actions/setup-java) | 2,045 | TypeScript | MIT (LICENSE) | 2026-12-10 | لا |
| [android-actions/setup-android](https://github.com/android-actions/setup-android) | 310 | TypeScript | MIT (LICENSE) | 2026-09-17 | لا |
| [r0adkll/sign-android-release](https://github.com/r0adkll/sign-android-release) | 411 | JavaScript | MIT (LICENSE) | 2026-05-20 | لا |
| [ReactiveCircus/android-emulator-runner](https://github.com/ReactiveCircus/android-emulator-runner) | 1,321 | TypeScript | Apache-2.0 (LICENSE) | 2026-12-16 | لا |

**إيه اللي نستخدمه منه بالظبط**

- **`android/nowinandroid`** — المرجع الأول لبنية تطبيق أندرويد: معمارية، اختبارات، وسير عمل GitHub Actions جاهز.
- **`android/compose-samples`** — ننسخ منها الشاشات والأنماط (قوائم، تفاصيل، ثيمات) بدل البدء من صفر.
- **`JetBrains/compose-multiplatform`** — لو نفس الواجهة هتشتغل على أندرويد وسطح المكتب مع كود مشترك.
- **`gradle/actions`** — تسريع البناء في CI بالكاش. فيه مكوّن مملوك داخل المستودع (gradle-actions-caching).
- **`actions/setup-java`** — خطوة أساسية قبل بناء APK (Temurin 17).
- **`android-actions/setup-android`** — تثبيت أدوات البناء والمنصات داخل الـ runner قبل gradle assemble.
- **`r0adkll/sign-android-release`** — يوقّع الـ APK بعد البناء بمفتاح محفوظ في GitHub Secrets بدون كشفه.
- **`ReactiveCircus/android-emulator-runner`** — اختبار الواجهة على محاكي قبل إصدار الـ APK.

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
