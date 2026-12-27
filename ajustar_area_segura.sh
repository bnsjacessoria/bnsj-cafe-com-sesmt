#!/bin/sh
# Ajusta um vídeo 9:16 já renderizado à área segura (ver GUIA-VIDEOS.md).
set -eu
[ $# -eq 2 ] || { echo "uso: $0 entrada.mp4 saida.mp4" >&2; exit 1; }
ffmpeg -nostdin -n -v error -i "$1" -filter_complex \
"[0:v]scale=1080:1920,split[a][b];[a]crop=1080:1500:0:300,scale=1080:1920,boxblur=40:3,eq=brightness=-0.25[bg];[b]scale=886:1574[fg];[bg][fg]overlay=97:300,format=yuv420p[v]" \
-map "[v]" -map "0:a?" -c:v libx264 -crf 19 -c:a copy -movflags +faststart "$2"
