# Visuals — الصور

من هنا تطلع صور الفيديو: توليد، إزالة خلفية، تحسين، أو قراءة نص من صورة.

## توليد الصور

### 1) ComfyUI — الأقوى والمجاني
```bash
git clone https://github.com/Comfy-Org/ComfyUI && cd ComfyUI
pip install -r requirements.txt
python main.py
```
بيفتح على `http://127.0.0.1:8188`، وبيقبل أوامر من بايثون عبر الـAPI — وده اللي القالب `05_images_comfyui.py` بيعمله.

### 2) InvokeAI — واجهة أسهل لنفس الشغل
```bash
pip install invokeai
invokeai-web
```

> **مهم:** موديلات الصور (Checkpoints) بتتحمّل من Hugging Face أو Civitai في مجلد `models/` **بره المستودع**. بعض الموديلات ليها شروط استخدام — راجعها قبل الاستخدام التجاري.

## إزالة الخلفية

### 3) rembg
```bash
pip install "rembg[cpu,cli]"
rembg i input.jpg output.png
```

## تحسين وتكبير الصور

### 4) chaiNNer — سلسلة خطوات مرئية
من https://github.com/chaiNNer-org/chaiNNer (نسخة جاهزة لويندوز/لينكس). بيوصل تكبير + تنظيف + إزالة ضوضاء في سلسلة واحدة.

## قراءة نص من الصور (OCR)

### 5) PaddleOCR — عربي وإنجليزي
```bash
pip install paddleocr
paddleocr --image_dir shot.jpg --lang ar
```

### 6) EasyOCR — أسهل في التثبيت
```bash
pip install easyocr
python -c "import easyocr; print(easyocr.Reader(['ar','en']).readtext('shot.jpg'))"
```

### 7) opencv — معالجة الصور والفيديو بالكود
```bash
pip install opencv-python
```
القص، التكبير، إضافة نص على الصورة، وتحويل الصيغ.

## الترتيب اللي بنشتغل بيه

```
نص المشهد → ComfyUI (توليد) → rembg (خلفية شفافة) → chaiNNer (تكبير) → images/
```

القوالب الجاهزة:
- `templates/06_images_comfyui.py`
- `templates/07_remove_bg_rembg.sh`

## ملاحظات
- **مفيش موديلات ولا صور جوه المستودع.** المخرجات في `output/` ومستثناة.
- التوليد بيستهلك وقت ومعالج؛ ابدأ بمقاس صغير وبعدين كبّر.

<!-- BEGIN GENERATED:table -->

## كل أدوات المجلد (مولّد من `data/tools.json`)

**١٤ أداة** — كلها مقيسة من GitHub API في `2026-12-17T20:19:37Z`.

| الأداة | بتعمل إيه | الرخصة · ملفها | آخر كوميت (حتى `verified_at`) | ★ |
|---|---|---|---|---|
| [ComfyUI](https://github.com/Comfy-Org/ComfyUI) | توليد صور بمخططات (الأقوى والمجاني) | `GPL-3.0` · `LICENSE` | 2026-12-17 | 151758 |
| [InvokeAI](https://github.com/invoke-ai/InvokeAI) | توليد وتعديل صور بواجهة أسهل | `Apache-2.0` · `LICENSE` | 2026-12-17 | 29372 |
| [rembg](https://github.com/danielgatis/rembg) | إزالة خلفية الصور | `MIT` · `LICENSE.txt` | 2026-12-17 | 26239 |
| [chaiNNer](https://github.com/chaiNNer-org/chaiNNer) | تكبير وتحسين الصور بسلسلة خطوات | `GPL-3.0` · `LICENSE` | 2026-11-02 | 6239 |
| [PaddleOCR](https://github.com/PaddlePaddle/PaddleOCR) | قراءة النص من الصور (عربي وإنجليزي) | `Apache-2.0` · `LICENSE` | 2026-12-03 | 94616 |
| [EasyOCR](https://github.com/JaidedAI/EasyOCR) | قراءة نص من الصور بتثبيت سهل | `Apache-2.0` · `LICENSE` | 2026-11-13 | 30228 |
| [opencv](https://github.com/opencv/opencv) | معالجة صور وفيديو بالكود | `Apache-2.0` · `LICENSE` | 2026-12-17 | 92082 |
| [diffusers](https://github.com/huggingface/diffusers) | مكتبة موديلات انتشار ببايثون | `Apache-2.0` · `LICENSE` | 2026-12-17 | 35122 |
| [upscayl](https://github.com/upscayl/upscayl) | تكبير الصور بواجهة جاهزة | `AGPL-3.0` · `LICENSE` | 2026-03-27 | 54475 |
| [ImageMagick](https://github.com/ImageMagick/ImageMagick) | تحويل ودفعات صور من سطر الأوامر | ملف رخصة موجود · معرّف SPDX غير متحقق · `LICENSE` (ImageMagick License) | 2026-12-17 | 18108 |
| [libvips](https://github.com/libvips/libvips) | معالجة صور سريعة بذاكرة قليلة | `LGPL-2.1` · `LICENSE` | 2026-12-17 | 11899 |
| [Pillow](https://github.com/python-pillow/Pillow) | قص وتحجيم وتحويل صيغ الصور | ملف رخصة موجود · معرّف SPDX غير متحقق · `LICENSE` (The Python Imaging Library (PIL) is) | 2026-12-17 | 14088 |
| [tesseract](https://github.com/tesseract-ocr/tesseract) | OCR الكلاسيكي السريع | `Apache-2.0` · `LICENSE` | 2026-12-16 | 77961 |
| [sd-scripts](https://github.com/kohya-ss/sd-scripts) | تدريب LoRA وتخصيص موديلات الصور | `Apache-2.0` · `LICENSE.md` | 2026-11-23 | 7302 |

الأرقام فوق مقيسة من GitHub API، ومفيش رقم مكتوب بإيد. للتحقق: `bash verify.sh --only Visuals`.

<!-- END GENERATED:table -->
