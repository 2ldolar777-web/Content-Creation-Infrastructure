# Video_Automation — المونتاج والترجمة

هنا بيتجمع كل حاجة: الصوت + الصور + الترجمة = فيديو.

## سكربتات جاهزة في المجلد ده

| السكربت | بيعمل إيه | محتاج إيه |
|---|---|---|
| `images_to_video.sh` | يركّب صور على ملف صوت ويطلّع MP4 | FFmpeg |
| `burn_subtitles.sh` | يحرق ملف SRT على فيديو بخط عربي | FFmpeg + خط عربي (Noto Naskh Arabic) |

```bash
bash Video_Automation/images_to_video.sh images/ audio/clean.wav output/video.mp4 4
bash Video_Automation/burn_subtitles.sh output/video.mp4 subs/transcript.srt output/final.mp4
```

المقاس والـFPS والجودة متغيّرات: `WIDTH=1920 HEIGHT=1080 FPS=30 CRF=20`.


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
