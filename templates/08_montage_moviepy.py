#!/usr/bin/env python3
"""08_montage_moviepy.py — يركّب الصور على الصوت ويعمل فيديو.

الاستخدام:
    python 08_montage_moviepy.py [images] [audio/clean.wav] [output/video_silent.mp4]

محتاج: pip install moviepy  +  FFmpeg متثبّت على الجهاز.
بيوزّع مدة الصوت على عدد الصور، وبيعمل انتقال تلاشي بين الصور.
"""
import os
import sys

from moviepy import AudioFileClip, ImageClip, concatenate_videoclips

IMAGES_DIR = sys.argv[1] if len(sys.argv) > 1 else "images"
AUDIO_FILE = sys.argv[2] if len(sys.argv) > 2 else "audio/clean.wav"
OUT_FILE = sys.argv[3] if len(sys.argv) > 3 else "output/video_silent.mp4"
FPS = 30
CROSSFADE = 0.4


def main() -> None:
    names = sorted(
        f for f in os.listdir(IMAGES_DIR)
        if f.lower().endswith((".png", ".jpg", ".jpeg", ".webp"))
    )
    if not names:
        raise SystemExit(f"مفيش صور في {IMAGES_DIR}")

    if not os.path.exists(AUDIO_FILE):
        raise SystemExit(f"مش لاقي الصوت: {AUDIO_FILE}")

    audio = AudioFileClip(AUDIO_FILE)
    per_image = audio.duration / len(names)
    if per_image <= CROSSFADE * 2:
        raise SystemExit("الصوت قصير أوي على عدد الصور — قلّل الصور أو زوّد مدة الصوت.")

    clips = []
    for name in names:
        path = os.path.join(IMAGES_DIR, name)
        clip = (
            ImageClip(path)
            .with_duration(per_image)
            .resized(height=1080)
            .with_position("center")
        )
        clips.append(clip)

    video = concatenate_videoclips(clips, method="compose", padding=-CROSSFADE)
    os.makedirs(os.path.dirname(OUT_FILE) or ".", exist_ok=True)
    video.write_videofile(OUT_FILE, fps=FPS, codec="libx264", audio=False, preset="medium")
    print("تم:", OUT_FILE, f"({len(names)} صورة · {per_image:.1f} ثانية لكل صورة)")


if __name__ == "__main__":
    main()
