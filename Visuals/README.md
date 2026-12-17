# Visuals — الصور

من هنا تطلع صور الفيديو: توليد، إزالة خلفية، تحسين، أو قراءة نص من صورة.

## سكربتات جاهزة في المجلد ده

| السكربت | بيعمل إيه | محتاج إيه |
|---|---|---|
| `remove_bg.sh` | يشيل خلفية صورة أو مجلد صور ويطلع PNG شفاف في `nobg/` | rembg |
| `upscale.sh` | يكبّر ويحسّن الصور (×2 / ×3 / ×4) | Real-ESRGAN (نسخة تنفيذية أو نسخة بايثون) |

```bash
bash Visuals/remove_bg.sh images/ images/nobg
bash Visuals/upscale.sh images/ images/upscaled
```

الصور اللي بتطلع من `remove_bg.sh` في `images/nobg/` بتستخدمها مرحلة المونتاج تلقائيًا لو أسماء الصور مطابقة.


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
