# Audio — الصوت

الصوت بيتقسم لتلات حاجات: **تحويل نص لصوت (TTS)**، **تفريغ صوت لنص (STT)**، و**تنظيف الصوت**.

## تحويل النص لصوت (TTS)

### 1) piper1-gpl — الأسرع والأخف
```bash
pip install piper-tts
# نزّل موديل صوت عربي أو إنجليزي (بيتحمّل بره المستودع في مجلد models/)
echo "أهلاً بيك" | piper -m models/ar.onnx -f out.wav
```
بيشتغل على CPU عادي. مناسب لفيديو طويل بدون انتظار.

### 2) sherpa-onnx — TTS + STT بدون إنترنت
```bash
pip install sherpa-onnx
```
مناسب لو عايز تشتغل أوفلاين تمامًا (صوت وتفريغ) على ويندوز/لينكس/أندرويد.

### 3) espeak-ng — خفيف جدًا للاختبار
```bash
espeak-ng -v ar -w out.wav "نص تجريبي"
```
صوته آلي، بس مفيد إنك تختبر المونتاج قبل ما تسجّل الصوت النهائي.

## تفريغ الصوت لنص (STT)

### 4) whisper.cpp — الأسرع محليًا
```bash
git clone https://github.com/ggml-org/whisper.cpp && cd whisper.cpp
sh ./models/download-ggml-model.sh base
./build/bin/whisper-cli -f audio.wav -l ar -otxt
```

### 5) whisper (OpenAI) — نفس الدقة ببايثون
```bash
pip install openai-whisper
whisper audio.wav --language ar --model small
```

## تنظيف الصوت

### 6) DeepFilterNet — إزالة ضوضاء
```bash
# نسخة جاهزة (أسرع):
deep-filter audio.wav
# أو بايثون: pip install deepfilternet
```

### 7) pedalboard — معالجة بالكود
```bash
pip install pedalboard
```
تطبيع الصوت، ضغط، فلتر، وقص الصمت — كله من بايثون.

## الترتيب اللي بنشتغل بيه

```
script.txt → TTS (Piper) → تنظيف (DeepFilterNet) → تفريغ للتحقق (whisper.cpp) → voice.wav
```

القوالب الجاهزة:
- `templates/03_tts_piper.sh`
- `templates/04_clean_audio_deepfilter.sh`
- `templates/05_transcribe_whispercpp.sh`

## ملاحظات
- **أوزان الموديلات مش جوه المستودع**: بتتحمّل في مجلد `models/` وده مستثنى في `.gitignore`.
- مفيش أي خدمة صوت مدفوعة. كل الأدوات هنا بتشتغل على جهازك.

<!-- BEGIN GENERATED:table -->

## كل أدوات المجلد (مولّد من `data/tools.json`)

**١٦ أداة** — كلها مقيسة من GitHub API في `2026-12-17T20:19:37Z`.

| الأداة | بتعمل إيه | الرخصة · ملفها | آخر كوميت (حتى `verified_at`) | ★ |
|---|---|---|---|---|
| [piper1-gpl](https://github.com/OHF-Voice/piper1-gpl) | تحويل نص لصوت بشري محليًا وبسرعة | `GPL-3.0` · `COPYING` | 2026-12-17 | 6658 |
| [sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx) | TTS وتفريغ صوت بدون إنترنت | `Apache-2.0` · `LICENSE` | 2026-12-17 | 16692 |
| [espeak-ng](https://github.com/espeak-ng/espeak-ng) | TTS خفيف جدًا للاختبار السريع | `GPL-3.0` · `COPYING` | 2026-12-15 | 7117 |
| [whisper.cpp](https://github.com/ggml-org/whisper.cpp) | تفريغ صوت لنص محليًا على المعالج | `MIT` · `LICENSE` | 2026-12-11 | 56208 |
| [whisper](https://github.com/openai/whisper) | تفريغ صوت لنص (النسخة الأصلية) | `MIT` · `LICENSE` | 2026-08-31 | 114989 |
| [DeepFilterNet](https://github.com/Rikorose/DeepFilterNet) | تنظيف الصوت وإزالة الضوضاء | ملف رخصة موجود · معرّف SPDX غير متحقق · `LICENSE` (License) | 2026-11-06 | 5238 |
| [pedalboard](https://github.com/spotify/pedalboard) | معالجة صوت بالكود (فلتر/ضغط/تطبيع) | `GPL-3.0` · `LICENSE` | 2026-11-09 | 6569 |
| [faster-whisper](https://github.com/SYSTRAN/faster-whisper) | تفريغ أسرع بنفس الدقة | `MIT` · `LICENSE` | 2026-12-17 | 27573 |
| [whisperX](https://github.com/m-bain/whisperX) | تفريغ بتوقيت كل كلمة وفصل المتحدثين | `BSD-2-Clause` · `LICENSE` | 2026-11-21 | 26903 |
| [librosa](https://github.com/librosa/librosa) | تحليل صوت (نغمات وإيقاع وطيف) | `ISC` · `LICENSE.md` | 2026-12-14 | 10190 |
| [python-audio-separator](https://github.com/nomadkaraoke/python-audio-separator) | فصل الغنا عن الموسيقى (stems) | `MIT` · `LICENSE` | 2026-12-14 | 1567 |
| [pyannote-audio](https://github.com/pyannote/pyannote-audio) | فصل المتحدثين عن بعض | `MIT` · `LICENSE` | 2026-12-03 | 10918 |
| [fish-speech](https://github.com/fishaudio/fish-speech) | توليد صوت واستنساخ نبرة متعدد اللغات | ملف رخصة موجود · معرّف SPDX غير متحقق · `LICENSE` (FISH AUDIO COMMUNITY LICENSE AGREEMENT) | 2026-10-29 | 34204 |
| [ultimatevocalremovergui](https://github.com/Anjok07/ultimatevocalremovergui) | واجهة جاهزة لفصل الغنا عن الموسيقى | ملف رخصة موجود · معرّف SPDX غير متحقق · `LICENSE` (Ultimate Vocal Remover 6) | 2026-12-11 | 28068 |
| [silero-vad](https://github.com/snakers4/silero-vad) | اكتشاف الكلام وتقسيم الصوت | `MIT` · `LICENSE` | 2026-11-26 | 10923 |
| [whisper-timestamped](https://github.com/linto-ai/whisper-timestamped) | تفريغ بتوقيتات دقيقة للكلمات | `AGPL-3.0` · `LICENSE` | 2026-09-28 | 2866 |

الأرقام فوق مقيسة من GitHub API، ومفيش رقم مكتوب بإيد. للتحقق: `bash verify.sh --only Audio`.

<!-- END GENERATED:table -->
