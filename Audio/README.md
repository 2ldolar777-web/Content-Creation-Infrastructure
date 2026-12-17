# Audio — الصوت

الصوت بيتقسم لتلات حاجات: **تحويل نص لصوت (TTS)**، **تفريغ صوت لنص (STT)**، و**تنظيف الصوت**.

## سكربتات جاهزة في المجلد ده

| السكربت | بيعمل إيه | محتاج إيه |
|---|---|---|
| `tts.sh` | يحوّل نص لصوت: piper الأول، ولو مش موجود espeak-ng | piper + موديل `.onnx`، أو espeak-ng |
| `transcribe.sh` | يفرّغ صوت لنص ويطلّع `.txt` + `.srt` | whisper.cpp أو openai-whisper |

```bash
bash Audio/tts.sh script.txt audio/voice.wav
bash Audio/transcribe.sh audio/voice.wav ar subs
```

السكربتين بيفحصوا الأداة الأول، ولو مش متثبتة بيطبعوا أمر التثبيت بالعربي بدل ما يقعوا.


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
