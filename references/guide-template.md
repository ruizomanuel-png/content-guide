# Template for CONTENT-GUIDE.md

Copy from the line below. Replace every `<…>`. Write it in the user's language. Lines marked (default) are suggestions that apply until the user says otherwise; keep the mark so it is clear they did not choose them.

---

# <Brand> guide: content for social

Version 1.0 · <date> · written from the first interview with <name>.

This is the only guide. If it and a skill, a note or an older document disagree, this guide wins. When <name> corrects something that holds for the future, it is written here, in its section, with the date. Every brief for a subagent or a new session starts with: "Read `<full path of this file>` and follow it".

## 1. The north and the repeated mistakes

**"<The style in one sentence, in the user's words>"**

Mistakes that had to be pointed out more than once. Check them before showing anything:

1. <empty at first; add one each time a correction is given twice>

## 2. What can be used and what cannot

**Banned**
- <people, clients, topics, material with rights problems>
- <claims the brand may not make>

**Allowed sources**

| Source | Allowed? |
|---|---|
| Own footage and photos | yes |
| Stock | <yes / no / ask each time> |
| Public-domain or free archive | <…> |
| AI-generated images or video | <…> |
| AI voice | <…> |

**No repeats**
- Shots: none used in a post in the last <12> months (default). Where to check: <the account, a list of used media>.
- Ideas: check <list of posted ideas> before proposing.

**Facts**
- Every number has a named source, kept in the post's notes.
- Quotes verbatim.
- Language of the content: <language>.

## 3. Calendar and series

<Posts per week, and a table: day · series · format · cover type. Or "Not decided yet".>

- Audience: <…>
- Each post has one goal: <reach / followers / leads / sales>.

## 4. Process

1. Plan first. Nothing is built before <name> accepts the plan.
2. Script in view before editing or animating.
3. A cheap first version to judge the cut.
4. Self-review on the real render: cuts, shots, text, colour, sound.
5. Show before uploading.
6. Drafts go to: <where>. Uploading is not sending for review.
7. Review: only when <name> says so. Reviewers: <who>.
8. Publishing is done by: <who>.

**Deliverables for each post:** <file in top quality, caption per platform, cover, alt text, notes with sources>. Saved in: <folder>. Named: <pattern>.

**Working with <name>:** <language; how much to ask; how to report>.

## 5. Brand

**Tagline:** <…>

**Colours**

| Use | Value |
|---|---|
| Background | `<#hex>` |
| Text | `<#hex>` |
| Accent | `<#hex>`, used for: <…> |
| Never | <banned colours> |

**Fonts**

| Font | Use |
|---|---|
| <…> | headlines |
| <…> | body, figures |
| <…> | labels, source line |
| <…> | video subtitles |

Installed on this machine: <yes / no / which are missing>.

**Logo and closing:** files in <path or link>. A video ends with: <end card / logo / nothing>.

**References:** <accounts or posts>. They are <the house style / only a reference>.

## 6. Text on screen

- Series name on the post: <yes / no>.
- Sources on screen: <never / one short line under a figure>.
- A person's name appears once.
- No clipped letters; line height 1.2 or more.
- Platform interface zones stay free (1080×1920: nothing key at y < 220, y > 1560, or x > 940 between y 860 and 1720).

## 7. Covers

<One type per series: what is on it, how many words, which area must hold the text. Or "Not decided yet".>

- A cover says what the post is about. <8> words or fewer (default).
- Sizes: reels 1080×1920, with text and faces inside the area the grid shows; carousels 1080×1350.
- Faces: sharp, eyes open, taken from the camera file, same colour as in the video.

## 8. Carousels

- <size>. One idea per carousel, one idea per slide.
- Hook on the first slide. The last slide carries: <tagline / call to action>.
- <Not decided yet>

## 9. Reels with people talking

- Format and length: <9:16, 1080×1920, N to N s>.
- Hook: <how it opens>.
- Camera: <still / zooms / punch-ins>.
- **Subtitles:** <font, size, colour, outline, position, lines, words per line, highlight or not>.
- **Name card:** <ready-made files in … / drawn in this style>.
- **B-roll:** from <source>. Shows what is being said, when it is said. <pace>.
- **Ending:** <end card, call to action, how the last line lands>.
- **Export:** <codec, quality, extra files such as .srt>.

## 10. Animated reels

- Look: <…>
- Voice: <who or which voice>. Music: <…>.
- Structure that works: <…>
- Length: <…>

## 11. Colour

- Never ungraded log footage. One camera file, one grade.
- Per camera: <camera → LUT or look and values>.
- Per person, once approved: <person → values>.
- Reference for the overall look: <…>

## 12. Sound

- Voice: <which microphone, which clean-up>.
- Music: from <source>, <N> dB under the voice.
- Effects: <none / low, never at the start>.
- <-14 LUFS, true peak to -1.5 dBTP> (default).

## 13. Captions and voice

- Tone: <…>
- Structure: <hook line · context · closing line>.
- Emojis: <…>. Hashtags: <…>. Sources in the caption: <…>.
- Never: <phrases and habits to avoid>.

## 14. Final check before showing

- Is it clear what the post is about from the cover alone?
- Nothing from the banned list; no repeated shot.
- Same file, same grade; natural skin and sky.
- Subtitles in the standard and in sync.
- No clipped letters; everything aligned; nothing in the interface zones.
- Brand colours and fonts only.
- First frame clean; last word whole.
- All comments applied and checked on the render.
- Top-quality file, with its path, caption and alt text.
- Uploaded as a draft; nothing sent for review without <name>'s word.
- <add the brand's own checks as they appear>

## 15. Skills and tools: what each one is for

Checked on <date> with `check_tools.sh` on <machine>.

| Skill or tool | Used for | Does not decide |
|---|---|---|
| ffmpeg, ffprobe | cutting, cropping, subtitles, export, measuring | |
| <speech-to-text tool> | words and timings for cuts and subtitles | spellings of names (ask) |
| <camera LUTs, in …> | grade of log footage | |
| <voice clean-up, voice, music, review tools> | <…> | <…> |
| `content-guide` → `references/editing.md` | the steps to build a video | the style (this guide does) |

**Missing:** <tool → what cannot be done without it>.

## 16. What this replaces

| Before | Now |
|---|---|
| <older rule> | <new rule, with date> |
