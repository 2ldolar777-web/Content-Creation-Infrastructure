# Video_Automation — المونتاج والترجمة

هنا بيتجمع كل حاجة: الصوت + الصور + الترجمة = فيديو.

## الأدوات

### 1) FFmpeg — الأساس اللي كل حاجة بتعتمد عليه
```bash
# ويندوز: نزّل من ffmpeg.org أو winget install ffmpeg
# لينكس: sudo apt install ffmpeg
ffmpeg -version
```
بيقص، يدمج، يسرّع، يضغط، ويحرق الترجمة على الفيديو.

### 2) moviepy — مونتاج بالكود
```bash
pip install moviepy
```
تركيب صور على صوت، إضافة نص، انتقالات — كله من بايثون (القالب `07_montage_moviepy.py`).

### 3) MoneyPrinterTurbo — مرجع كامل لفيديو من فكرة
```bash
git clone https://github.com/harry0703/MoneyPrinterTurbo && cd MoneyPrinterTurbo
pip install -r requirements.txt
python main.py
```
مفيد تشوف إزاي حد ركّب نفس الخط (فكرة → سكريبت → صوت → مشاهد → مونتاج) في مشروع واحد.

### 4) pyvideotrans — ترجمة ودبلجة
```bash
uv run cli.py --task vtv --name "./video.mp4" --source_language_code ar --target_language_code en
```
بيترجم الفيديو ويدبلجه، وفيه وضع أوفلاين بـ Ollama.

### 5) yt-dlp — تحميل فيديو/صوت من مصادر مسموح بها
```bash
pip install -U yt-dlp
yt-dlp -f "bv*+ba/b" -o "in/%(title)s.%(ext)s" "الرابط"
```
**مسموح فقط** للمحتوى اللي من حقك أو مصرّح بتحميله.

### 6) argos-translate — ترجمة بدون إنترنت
```bash
pip install argostranslate
```
بيترجم ملف الترجمة (SRT) من غير أي API مدفوع.

### 7) lossless-cut — قص سريع بدون إعادة ترميز
من https://github.com/mifi/lossless-cut — بتحدد الجزء وتقصه في ثواني بدون ما الجودة تقل.

## الترتيب اللي بنشتغل بيه

```
voice.wav + images/ → MoviePy أو FFmpeg → video.mp4 → ترجمة (Argos) → SRT → حرق الترجمة (FFmpeg) → final.mp4
```

القوالب الجاهزة:
- `templates/08_montage_moviepy.py`
- `templates/09_subs_and_translate.sh`
- `templates/10_run_all.sh` (بيشغّل الخط كله)

## ملاحظات
- **مفيش فيديو ولا صوت جوه المستودع.** المخرجات في `output/`.
- **صفر أدوات مدفوعة**: كل اللي فوق بيشتغل على جهازك.

<!-- BEGIN GENERATED:table -->

## كل أدوات المجلد (مولّد من `data/tools.json`)

**١٨ أداة** — كلها مقيسة من GitHub API في `2026-12-17T20:19:37Z`.

| الأداة | بتعمل إيه | الرخصة · ملفها | آخر كوميت (حتى `verified_at`) | ★ |
|---|---|---|---|---|
| [FFmpeg](https://github.com/FFmpeg/FFmpeg) | قص ودمج وضغط وحرق ترجمة | ملف رخصة موجود · معرّف SPDX غير متحقق · `LICENSE.md` (License) | 2026-12-17 | 69734 |
| [moviepy](https://github.com/Zulko/moviepy) | مونتاج بالكود ببايثون | `MIT` · `LICENCE.txt` | 2026-08-26 | 15335 |
| [MoneyPrinterTurbo](https://github.com/harry0703/MoneyPrinterTurbo) | فيديو كامل من فكرة واحدة (مرجع كامل) | `MIT` · `LICENSE` | 2026-12-17 | 149574 |
| [pyvideotrans](https://github.com/jianchang512/pyvideotrans) | ترجمة ودبلجة فيديو | `GPL-3.0` · `LICENSE` | 2026-12-17 | 20128 |
| [yt-dlp](https://github.com/yt-dlp/yt-dlp) | تحميل فيديو أو صوت من مصادر مسموح بها | `Unlicense` · `LICENSE` | 2026-12-14 | 216269 |
| [argos-translate](https://github.com/argosopentech/argos-translate) | ترجمة بدون إنترنت | `MIT` · `LICENSE` | 2026-11-28 | 6734 |
| [lossless-cut](https://github.com/mifi/lossless-cut) | قص سريع بدون إعادة ترميز | `GPL-2.0` · `LICENSE` | 2026-12-16 | 47219 |
| [auto-editor](https://github.com/WyattBlue/auto-editor) | قص الصمت والوقفات تلقائيًا | `Unlicense` · `LICENSE` | 2026-12-17 | 6483 |
| [VideoLingo](https://github.com/Huanshere/VideoLingo) | ترجمة ونسخ فيديو بخط واحد | `Apache-2.0` · `LICENSE` | 2026-12-17 | 19677 |
| [PyAV](https://github.com/PyAV-Org/PyAV) | تحكم كامل في الفيديو من بايثون | `BSD-3-Clause` · `LICENSE.txt` | 2026-12-17 | 3359 |
| [HandBrake](https://github.com/HandBrake/HandBrake) | تحويل وضغط فيديو بدفعات | ملف رخصة موجود · معرّف SPDX غير متحقق · `LICENSE` (HandBrake License) | 2026-12-17 | 25424 |
| [remotion](https://github.com/remotion-dev/remotion) | فيديو بالكود (React) | ملف رخصة موجود · معرّف SPDX غير متحقق · `LICENSE.md` (Remotion License) | 2026-12-17 | 80038 |
| [LibreTranslate](https://github.com/LibreTranslate/LibreTranslate) | ترجمة self-hosted بواجهة API | `AGPL-3.0` · `LICENSE` | 2026-12-14 | 18062 |
| [subtitleedit](https://github.com/SubtitleEdit/subtitleedit) | تحرير وترجمة ملفات الترجمة | `MIT` · `LICENSE` | 2026-12-17 | 15368 |
| [imageio-ffmpeg](https://github.com/imageio/imageio-ffmpeg) | FFmpeg جاهز جوه بايثون | `BSD-2-Clause` · `LICENSE` | 2026-11-26 | 311 |
| [obs-studio](https://github.com/obsproject/obs-studio) | تسجيل الشاشة والبث | `GPL-2.0` · `COPYING` | 2026-12-16 | 81119 |
| [MediaInfo](https://github.com/MediaArea/MediaInfo) | قراءة بيانات أي ملف فيديو | `BSD-2-Clause` · `LICENSE` | 2026-12-17 | 2100 |
| [mpv](https://github.com/mpv-player/mpv) | مشغّل فيديو دقيق للمراجعة | ملف رخصة موجود · معرّف SPDX غير متحقق · `LICENSE.GPL` (GNU GENERAL PUBLIC LICENSE) | 2026-12-16 | 38646 |

الأرقام فوق مقيسة من GitHub API، ومفيش رقم مكتوب بإيد. للتحقق: `bash verify.sh --only Video_Automation`.

<!-- END GENERATED:table -->
