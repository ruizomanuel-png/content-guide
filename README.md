# content-guide

A Claude Code skill that keeps a brand's rules for social content in one file and makes sure they are followed: posts, reels, carousels, covers, captions.

The first time you use it, it interviews you for about five minutes (brand, style, colours, fonts, where your footage lives, what is banned, who approves), checks which editing tools your machine has, and writes a `CONTENT-GUIDE.md` in your project. Every job after that starts by reading that file. When you correct something that should hold from now on, it is written into the guide with the date.

## Install

```bash
git clone https://github.com/ruizomanuel-png/content-guide ~/.claude/skills/content-guide
```

Then open Claude Code in your project folder and say what you want to make, or type `/content-guide`.

To update:

```bash
git -C ~/.claude/skills/content-guide pull
```

## What is inside

| File | What it is |
|---|---|
| `SKILL.md` | how the skill works, and the rules that hold for any brand |
| `references/onboarding.md` | the first-time interview |
| `references/guide-template.md` | the shape of the guide it writes for you |
| `references/editing.md` | how to build a video with ffmpeg, Python and a speech-to-text tool |
| `scripts/check_tools.sh` | reports which editing tools are installed; installs nothing |

## What you need

- Claude Code
- ffmpeg, Python 3 and a speech-to-text tool such as Whisper, for video
- Google Chrome, for covers and carousel slides
- your brand's font files
- your own footage, as camera originals where possible

Run the check yourself at any time:

```bash
bash ~/.claude/skills/content-guide/scripts/check_tools.sh "Your Headline Font" "Your Body Font"
```

The script works on macOS and Linux.
