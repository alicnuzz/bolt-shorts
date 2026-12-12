#!/bin/bash
# Tiny ffprobe stand-in (only what make_video.duration_of needs): prints the duration in seconds of the last argument.
f="${@: -1}"
ffmpeg -i "$f" 2>&1 | sed -n 's/.*Duration: \([0-9:.]*\).*/\1/p' | head -1 | awk -F: '{print $1*3600+$2*60+$3}'
