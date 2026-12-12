#!/usr/bin/env bash
# Docker ke bina start: ./bin (ffmpeg, deno) ko PATH me daal kar bot chalao.
export PATH="$PWD/bin:$PATH"
exec python3 -m opus
