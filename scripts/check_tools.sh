#!/usr/bin/env bash
# Checks which editing tools this machine has. Reads only; installs nothing.
# Usage: check_tools.sh ["Font Name" "Another Font" ...]
# Output: one line per tool: OK / MISSING / OPTIONAL-MISSING, then how to get it.

os="$(uname -s)"
if [ "$os" = "Darwin" ]; then pm="brew install"; else pm="sudo apt install"; fi

missing=0
line() { printf '%-18s %-17s %s\n' "$1" "$2" "$3"; }
have() { command -v "$1" >/dev/null 2>&1; }

echo "== Needed for any video =="
if have ffmpeg; then
  line ffmpeg OK "$(ffmpeg -version 2>/dev/null | head -1 | cut -d' ' -f1-3)"
  filters="$(ffmpeg -hide_banner -filters 2>/dev/null)"
  for f in subtitles lut3d loudnorm ebur128; do
    if echo "$filters" | grep -qE "[[:space:]]$f[[:space:]]"; then
      line "  filter $f" OK ""
    else
      line "  filter $f" MISSING "this ffmpeg build lacks it; install a full build ($pm ffmpeg)"
      missing=1
    fi
  done
else
  line ffmpeg MISSING "$pm ffmpeg"; missing=1
fi
if have ffprobe; then line ffprobe OK ""; else line ffprobe MISSING "comes with ffmpeg"; missing=1; fi
if have python3; then line python3 OK "$(python3 --version 2>&1)"; else line python3 MISSING "$pm python3"; missing=1; fi

echo
echo "== Words and subtitles (one is enough) =="
found_stt=0
for t in whisper whisper-cli whisper-cpp mlx_whisper; do
  if have "$t"; then line "$t" OK ""; found_stt=1; fi
done
if [ $found_stt -eq 0 ]; then
  line "speech-to-text" MISSING "pip install openai-whisper  (or a transcription connector such as Descript)"
  missing=1
fi

echo
echo "== Covers and carousels (HTML to image) =="
chrome=""
for c in "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
         "/Applications/Chromium.app/Contents/MacOS/Chromium" \
         "$(command -v google-chrome 2>/dev/null)" "$(command -v chromium 2>/dev/null)" \
         "$(command -v chromium-browser 2>/dev/null)"; do
  if [ -n "$c" ] && [ -x "$c" ]; then chrome="$c"; break; fi
done
if [ -n "$chrome" ]; then line "chrome" OK "$chrome"; else line "chrome" OPTIONAL-MISSING "install Google Chrome to render covers and slides"; fi

echo
echo "== Optional =="
if have node; then line node OK "$(node --version 2>&1)"; else line node OPTIONAL-MISSING "only for animated reels in code ($pm node)"; fi
if have exiftool; then line exiftool OK ""; else line exiftool OPTIONAL-MISSING "reads camera and log profile from a file ($pm exiftool)"; fi

if [ $# -gt 0 ]; then
  echo
  echo "== Brand fonts =="
  if have fc-list; then
    fonts="$(fc-list : family 2>/dev/null)"
  elif [ "$os" = "Darwin" ]; then
    fonts="$(ls ~/Library/Fonts /Library/Fonts /System/Library/Fonts /System/Library/Fonts/Supplemental 2>/dev/null)"
  else
    fonts=""
  fi
  for f in "$@"; do
    key="$(echo "$f" | tr -d ' ' | tr '[:upper:]' '[:lower:]')"
    if echo "$fonts" | tr -d ' ' | tr '[:upper:]' '[:lower:]' | grep -q "$key"; then
      line "$f" OK ""
    else
      line "$f" MISSING "install the font file, or keep it in a fonts/ folder in the project"
      missing=1
    fi
  done
fi

echo
echo "== Space =="
df -h . 2>/dev/null | awk 'NR==2 {print "free on this disk: " $4}'

echo
if [ $missing -eq 0 ]; then echo "RESULT: ready to edit"; else echo "RESULT: something needed is missing (see MISSING above)"; fi
exit 0
