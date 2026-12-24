---
name: content-guide
description: A brand's own guide for social content (posts, reels, carousels, covers/thumbnails, captions, briefs, plans, reviews for Instagram, TikTok, YouTube Shorts, LinkedIn), built from a short interview the first time it is used and followed on every job after that. Use FIRST, before any editing, design or writing skill, whenever the work is social content for a brand or creator, when briefing a subagent for that work, or when the user says "set up my content guide", "change my style", or corrects something that should hold from now on. If the project has its own dedicated guide skill, that one wins.
---

# Content guide

Every brand that posts has rules: its colours, where its footage lives, what is banned, who approves. This skill keeps those rules in one file, `CONTENT-GUIDE.md`, and makes sure it is read and followed. The first time, the file does not exist, so the skill interviews the user and writes it.

## 1. Find the guide

Look, in this order, and stop at the first hit:

1. `CONTENT-GUIDE.md` in the working directory, then in each parent up to the home folder.
2. `~/.claude/content-guide/*.md`. With one file, use it. With several (one per brand), ask which brand this job is for.

- **Found** → go to section 3.
- **Not found**, or the user asked to set up again → go to section 2.

## 2. First time: the interview

Nothing gets made before the guide exists. Tell the user in one line that this is a one-time setup of about five minutes, then follow `references/onboarding.md`. In short:

1. Ask what you can read first (brand kit, website, the account itself, past posts, an older guideline). Read it and fill in what it answers.
2. Ask only what is still missing, one round at a time, each question with a suggested answer. Use the question tool for choices and plain text for open answers. Speak the user's language. The last round checks the tools on the machine with `scripts/check_tools.sh` and says what is missing.
3. Write the guide from `references/guide-template.md`, in the user's language, to `CONTENT-GUIDE.md` in the project folder (or `~/.claude/content-guide/<brand>.md` if they want one guide for every folder).
4. Show a short summary of what was written and the full path of the file. Then carry on with the job they came for.

What the user did not decide stays in the guide as **"Not decided yet"**. Never fill a gap with a guess presented as their rule.

## 3. Every time after that

1. **Read `CONTENT-GUIDE.md` in full before doing anything.** Do not work from memory of it; it changes.
2. Follow it. Where it disagrees with another skill, a memory note or an older document, the guide wins. Other skills are tools: they explain how to do something (commands, templates, values), not which style applies.
3. If the job needs something marked "Not decided yet", ask that one thing, with a suggestion, and write the answer into the guide.
4. Start every brief for a subagent or a new session with the full path of the guide and "read it and follow it".
5. Before showing anything, go through the guide's final check and its list of repeated mistakes.

## 4. Building the video

The guide says which style applies. How to build it:

- If the guide's section 15 names an editing skill or plugin for this brand, use that.
- Otherwise follow `references/editing.md`: the steps from camera file to export with ffmpeg, Python and a speech-to-text tool, plus covers and carousel slides.
- `scripts/check_tools.sh` reports what this machine has and what is missing. It runs during the interview; run it again on a new machine before the first render. Ask before installing anything.

## 5. Rules that hold for any brand

These are craft, not taste. They apply even where the guide is silent. The guide can override one only by saying so.

**Process**
- Plan first; nothing is built before the user accepts the plan or brief.
- Show before uploading. Uploading a draft is not sending it for review. Never send for review, approve or publish without the user's word.
- Read every review comment, apply them, then check each one against the real render before calling it done.
- End every delivery with the full path of the file. Say plainly what was not checked.

**Facts**
- Every number has a named source, kept in the post's notes. No invented or rounded figures.
- Quotes are verbatim.
- Nothing from the guide's banned list, and no material the user has no right to post.
- No shot or idea reused from a recent post; check what is already out.

**Picture**
- No clipped letters: line height 1.2 or more, and zoom into a still of every title, label and subtitle before rendering.
- Keep text and key graphics out of the platform's interface zones. For 1080×1920 on Instagram and Shorts: nothing key at y < 220, at y > 1560, or at x > 940 between y 860 and 1720.
- Wide footage is cropped to vertical, never squeezed. Check that pixels are square.
- No shaky, soft, rotated or blown-out shots. Look at a still of each one.
- One camera file, one grade: the same person looks the same in every post and on the cover. Never ungraded log footage.
- Nothing that looks cheap next to the brand's best work: no clip-art, no crude hand-drawn maps, no text-only cards. Check it at phone size.

**Sound**
- Nothing on the first frame but voice and music.
- The last word is heard whole; the picture is gone before the next sentence starts.
- Subtitles carry every spoken word, in sync, and never sit over the face.
- -14 LUFS, true peak to -1.5 dBTP, unless the guide says otherwise. Loudness is measured, not heard: ask the user to listen to every first version.

## 6. Keeping it current

When the user gives a correction that holds for the future, write it into `CONTENT-GUIDE.md`, in the section it belongs to, with the date, and bump the version line at the top. Do not leave it only in a memory note or another skill. If it replaces an older rule, add a row to the "What this replaces" table. If a mistake is corrected twice, add it to the list of repeated mistakes.
