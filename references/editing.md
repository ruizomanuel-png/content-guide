# Editing a video: the how

The guide (`CONTENT-GUIDE.md`) says what the style is. This file says how to build a video with free tools: ffmpeg, Python and a speech-to-text tool. Every value marked **(guide)** comes from the brand's guide; if the guide has not decided it, ask.

If this machine has a dedicated editing skill or plugin for this brand, use it for the how and keep this file as the checklist. Section 15 of the guide lists what is installed.

Run `scripts/check_tools.sh` first if it has not been run on this machine.

## Folders

One folder per post. Never write into another post's folder.

```
<post>/
  raw/        camera files, untouched
  work/       everything made on the way (graded copies, audio, plan, stills)
  exports/    what gets delivered
  notes.md    sources, grades used, what was not checked
```

## 1. Look at the material

For every file, before using it:

```bash
ffprobe -v error -select_streams v:0 -show_entries stream=codec_name,width,height,r_frame_rate,sample_aspect_ratio,pix_fmt,color_transfer -of default=nw=1 FILE
ffmpeg -ss 5 -i FILE -frames:v 1 work/stills/NAME.png
```

- `sample_aspect_ratio` must be 1:1 (or absent). If not, add `setsar=1` after scaling to square pixels.
- Look at the still. Grey and flat means log footage: it needs a grade (step 4). The metadata often does not say so; the picture does.
- Reject shaky, soft, rotated or blown-out shots now.
- Audio: list the tracks (`ffprobe -show_streams -select_streams a`). A lapel microphone is often on another channel or in another file. Use the best one.

## 2. Get the words

Word-level timestamps drive both the cuts and the subtitles.

```bash
whisper raw/FILE.mov --model small --word_timestamps True --output_format json --output_dir work/
```

Then correct by hand: names, titles, mishearings. Ask for spellings instead of guessing. For a speaker in another language, use a human translation if one exists.

## 3. Plan the cut, and show it

Find the pauses:

```bash
ffmpeg -i raw/FILE.mov -af silencedetect=noise=-35dB:d=0.25 -f null - 2>&1 | grep silence_
```

Write `work/plan.json`: the ordered list of parts to keep, in source seconds, with the words each one carries and what covers it (face or which b-roll file).

- Cut inside a pause, never inside a word. Leave a little air after the last word of a part (about 0.15 to 0.3 s) so the consonant is whole.
- Length, pace, hook and ending **(guide)**.
- A cut on the same framing of the same person jumps. Cover it with b-roll, or reframe one side (scale 1.15 to 1.3) if the guide allows.
- B-roll shows what is being said, when it is said.

Show the plan to the user as a short storyboard (line, picture, seconds) before rendering anything. Nothing is built before they accept it.

## 4. Grade

- Log footage: the camera maker's LUT first, then a light touch.
- Normal footage: no LUT, only a light touch if needed.
- **One camera file, one set of values.** Decide them once on a reference still, write them into `work/grades.json` keyed by the camera file name, and reuse them for every part of that file, in every post and on the cover.

```bash
ffmpeg -i raw/FILE.mov -vf "lut3d=luts/CAMERA.cube,eq=contrast=1.05:saturation=1.1" -c:v prores_ks -profile:v 3 -c:a copy work/FILE-graded.mov
```

Show the user a still of as-shot beside graded for each new camera file. Look at full-size frames: natural skin, a sky that looks like sky, no crushed blacks or burnt whites.

## 5. Build the picture

Cut each part from the graded copy, cropped to the frame, all with the same size, frame rate and pixel format:

```bash
ffmpeg -ss START -to END -i work/FILE-graded.mov -vf "crop=ih*9/16:ih:X:0,scale=1080:1920,setsar=1" -r FPS -c:v prores_ks -profile:v 3 -c:a pcm_s24le -ar 48000 work/parts/01.mov
```

- `X` places the crop on the person. Wide footage is cropped, never squeezed: never `scale=1080:1920` alone on a 16:9 file.
- Keep the source frame rate. Do not mix rates.
- B-roll parts: same command, with the voice kept from the interview. Simplest way: build the full voice track from the face parts, then lay b-roll picture over it by time (`overlay` with `enable='between(t,A,B)'`, the b-roll shifted with `setpts=PTS+A/TB`).

Join with the concat demuxer:

```bash
printf "file '%s'\n" work/parts/*.mov > work/parts.txt
ffmpeg -f concat -safe 0 -i work/parts.txt -c copy work/cut.mov
```

Check every join: `ffmpeg -ss T -i work/cut.mov -frames:v 3 work/stills/join-%d.png` on each side. No black frame, no stray frame of the face.

```bash
ffmpeg -i work/cut.mov -vf blackdetect=d=0.03:pix_th=0.10 -an -f null - 2>&1 | grep black_
```

## 6. Subtitles

Write an `.ass` file from the corrected words, re-timed to the cut. Font, size, colour, outline, position, lines and words per line **(guide)**.

- Break lines by phrase, by hand, not every N words. Never leave the last word alone.
- Every spoken word, in order, in sync. None when nobody speaks.
- Never over the face, the name card, or the platform's interface zones.
- Line height 1.2 or more. Render one still per line and zoom in: no clipped descenders or accents.

```bash
ffmpeg -i work/cut.mov -vf "subtitles=work/subs.ass:fontsdir=fonts" -c:v prores_ks -profile:v 3 -c:a copy work/cut-subs.mov
```

Also save an `.srt` with the same lines for delivery.

## 7. Name card, logo, end card

Ready-made files with transparency go on top, after the grade, untouched:

```bash
ffmpeg -i work/cut-subs.mov -i assets/namecard.mov -filter_complex "[1:v]setpts=PTS+START/TB[n];[0:v][n]overlay=eof_action=pass" -c:v prores_ks -profile:v 3 -c:a copy work/cut-cards.mov
```

When it appears and leaves, and how the video ends **(guide)**. The end starts when the last word's sound ends; the picture is gone before the speaker moves toward the next sentence. Watch the last five seconds frame by frame.

## 8. Sound

1. Voice clean-up, if the guide asks for it, on the audio only, before mixing. Play the user a before and after.
2. Music: one piece, already there when the voice starts, not cut at a picture change. Level under the voice **(guide; 12 to 15 dB under is a common start)**. Measure both, do not guess:

```bash
ffmpeg -i VOICE.wav -af ebur128 -f null - 2>&1 | tail -12
```

3. Nothing on the first frame but voice and music. Fades must not eat words.
4. Final level, two passes of `loudnorm` (first pass prints the measured values, second uses them):

```bash
ffmpeg -i work/mix.wav -af loudnorm=I=-14:TP=-1.5:LRA=11:print_format=json -f null -
ffmpeg -i work/mix.wav -af loudnorm=I=-14:TP=-1.5:LRA=11:measured_I=..:measured_TP=..:measured_LRA=..:measured_thresh=..:linear=true -ar 48000 work/mix-final.wav
```

## 9. Export and measure

```bash
ffmpeg -i work/cut-cards.mov -i work/mix-final.wav -map 0:v -map 1:a -c:v libx264 -crf 18 -preset slow -pix_fmt yuv420p -c:a aac -b:a 256k -movflags +faststart exports/NAME-final.mp4
ffmpeg -i exports/NAME-final.mp4 -af ebur128=peak=true -f null - 2>&1 | tail -12
```

A cheap first version (`-crf 28 -preset veryfast`, half size) is enough to judge the cut. The delivered file is always top quality; say which file is the one to publish.

## 10. Check before showing

Make a contact sheet and read it like an editor:

```bash
ffmpeg -i exports/NAME-final.mp4 -vf "fps=1,scale=270:-1,tile=8x5" -frames:v 1 work/stills/sheet.png
```

- A still of every cut, every subtitle line, the first frame and the last five seconds.
- The guide's final check and its repeated mistakes, one by one.
- Loudness measured. Say that you measured it and did not hear it, and ask the user to listen.
- Write in `notes.md`: sources, the grade of each shot, what was not checked.
- End with the full path of the file.

## Covers and carousel slides

Build each one as an HTML page at the exact size, with the brand fonts loaded from files, and render it with headless Chrome:

```bash
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --hide-scrollbars --window-size=1080,1350 --screenshot=exports/slide-01.png work/slide-01.html
```

Reels covers 1080×1920 with text and faces inside the area the grid shows; carousels 1080×1350. Take the background frame from the camera file with the same grade as the video, not from a screen capture. Zoom into every text block before showing.
