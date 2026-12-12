#!/usr/bin/env bash
# Docker ke bina build: Python packages + ffmpeg + deno ./bin me taiyaar karta hai.
set -e

pip install --upgrade pip
pip install -r requirements.txt

mkdir -p bin

# ffmpeg (imageio-ffmpeg ke saath aata hai)
FFMPEG="$(python -c 'import imageio_ffmpeg as i; print(i.get_ffmpeg_exe())')"
ln -sf "$FFMPEG" bin/ffmpeg

# deno (pip package se; na mile to official installer try karo)
DENO="$(python -c 'import os, sysconfig; print(os.path.join(sysconfig.get_path("scripts"), "deno"))')"
if [ -x "$DENO" ]; then
  ln -sf "$DENO" bin/deno
else
  echo "pip deno nahi mila, installer try kar rahe hain..."
  curl -fsSL https://deno.land/install.sh | DENO_INSTALL="$PWD/.deno" sh
  ln -sf "$PWD/.deno/bin/deno" bin/deno
fi

echo "---- check ----"
./bin/ffmpeg -version | head -n 1
./bin/deno --version | head -n 1
echo "Build OK"
