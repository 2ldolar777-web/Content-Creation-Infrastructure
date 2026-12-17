# templates — قوالب تشغيل جاهزة

كل ملف هنا بيشتغل لوحده، ومكتوب في أول سطوره هو بيعمل إيه ومحتاج إيه.
القاعدة: **مفيش أي مفتاح ولا سر جوه أي قالب** — كل الإعدادات متغيّرات في أول الملف.

| # | الملف | بيعمل إيه | محتاج إيه |
|---|---|---|---|
| 01 | `01_script_outline.md` | قالب كتابة السكريبت (مقدمة/نقاط/خاتمة/توقيت) | مفيش — بتنسخه وتملاه |
| 02 | `02_research_and_fetch.sh` | يجهّز مجلد بحث ويحوّل المصادر لـ Markdown | yt-dlp · markitdown |
| 03 | `03_tts_piper.sh` | يحوّل `script.txt` لصوت | piper-tts |
| 04 | `04_clean_audio_deepfilter.sh` | ينضّف الصوت من الضوضاء | deep-filter |
| 05 | `05_transcribe_whispercpp.sh` | يفرّغ الصوت لنص للتحقق | whisper.cpp |
| 06 | `06_images_comfyui.py` | يولّد صور من ComfyUI بالـAPI | ComfyUI شغال |
| 07 | `07_remove_bg_rembg.sh` | يشيل خلفية كل الصور | rembg |
| 08 | `08_montage_moviepy.py` | يركّب الصور على الصوت ويعمل فيديو | moviepy + FFmpeg |
| 09 | `09_subs_and_translate.sh` | يترجم الترجمة ويحرقها على الفيديو | argostranslate + FFmpeg |
| 10 | `10_run_all.sh` | يشغّل الخط كله بالترتيب | كل اللي فوق |

## التشغيل

```bash
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
bash 10_run_all.sh
```

## الهيكل اللي القوالب بتشتغل عليه

```
work/
├── script.txt          # السكريبت النهائي (سطر لكل جملة)
├── research/           # مخرجات البحث والمصادر
├── images/             # صور المشاهد
├── audio/
│   ├── raw.wav
│   └── clean.wav
├── subs/
│   ├── ar.srt
│   └── en.srt
└── output/
    ├── video_silent.mp4
    └── final.mp4
```
