#!/usr/bin/env python3
"""06_images_comfyui.py — توليد صور من ComfyUI بالـAPI.

الطريقة:
  1) في ComfyUI: اعمل المخطط اللي يعجبك، وبعدين  Workflow → Export (API)  واحفظه
     في الملف:  comfy_workflow_api.json
  2) شغّل:  python 06_images_comfyui.py "وصف الصورة" 3

محتاج: ComfyUI شغال على http://127.0.0.1:8188
مفيش أي مفتاح ولا حساب — كله محلي.
"""
import json
import os
import sys
import time
import urllib.parse
import urllib.request
import uuid

SERVER = os.environ.get("COMFY_URL", "http://127.0.0.1:8188")
WORKFLOW_FILE = os.environ.get("COMFY_WORKFLOW", "comfy_workflow_api.json")
OUT_DIR = os.environ.get("COMFY_OUT", "images")
PROMPT_NODE_KEY = os.environ.get("COMFY_PROMPT_KEY", "text")


def load_workflow() -> dict:
    with open(WORKFLOW_FILE, encoding="utf-8") as fh:
        return json.load(fh)


def patch_prompt(workflow: dict, text: str) -> dict:
    """بيحطّ النص في أول عقدة فيها حقل نصي اسمه PROMPT_NODE_KEY."""
    for node in workflow.values():
        inputs = node.get("inputs", {})
        if PROMPT_NODE_KEY in inputs and isinstance(inputs[PROMPT_NODE_KEY], str):
            inputs[PROMPT_NODE_KEY] = text
            return workflow
    raise SystemExit(
        f"مفيش عقدة فيها حقل '{PROMPT_NODE_KEY}'. افتح المخطط وشوف اسم حقل النص "
        f"وحطّه في COMFY_PROMPT_KEY."
    )


def queue(workflow: dict) -> str:
    payload = json.dumps({"prompt": workflow, "client_id": str(uuid.uuid4())}).encode()
    req = urllib.request.Request(
        f"{SERVER}/prompt", data=payload, headers={"Content-Type": "application/json"}
    )
    with urllib.request.urlopen(req, timeout=60) as resp:
        return json.loads(resp.read())["prompt_id"]


def wait_for(prompt_id: str, timeout: int = 600) -> dict:
    deadline = time.time() + timeout
    while time.time() < deadline:
        with urllib.request.urlopen(f"{SERVER}/history/{prompt_id}", timeout=30) as resp:
            data = json.loads(resp.read())
        if prompt_id in data:
            return data[prompt_id]
        time.sleep(2)
    raise SystemExit("خلص الوقت والمخطط لسه شغال. شوف نافذة ComfyUI.")


def download_images(history: dict) -> list:
    os.makedirs(OUT_DIR, exist_ok=True)
    saved = []
    for node_out in history.get("outputs", {}).values():
        for image in node_out.get("images", []):
            query = urllib.parse.urlencode(
                {"filename": image["filename"], "subfolder": image.get("subfolder", ""),
                 "type": image.get("type", "output")}
            )
            with urllib.request.urlopen(f"{SERVER}/view?{query}", timeout=60) as resp:
                blob = resp.read()
            path = os.path.join(OUT_DIR, image["filename"])
            with open(path, "wb") as fh:
                fh.write(blob)
            saved.append(path)
    return saved


def main() -> None:
    if len(sys.argv) < 2:
        raise SystemExit('الاستخدام: python 06_images_comfyui.py "وصف الصورة" [عدد]')
    text = sys.argv[1]
    count = int(sys.argv[2]) if len(sys.argv) > 2 else 1
    base = load_workflow()
    for i in range(count):
        workflow = patch_prompt(json.loads(json.dumps(base)), text)
        for node in workflow.values():
            if "seed" in node.get("inputs", {}):
                node["inputs"]["seed"] = int(time.time() * 1000) % (2**32) + i
        prompt_id = queue(workflow)
        print(f"[{i+1}/{count}] اتبعت — prompt_id={prompt_id}")
        for path in download_images(wait_for(prompt_id)):
            print("  حفظ:", path)


if __name__ == "__main__":
    main()
