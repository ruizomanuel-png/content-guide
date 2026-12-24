# The first-time interview

The aim is a guide good enough to start working, in about five minutes. It is not a form to complete. Read first, ask second, and leave the rest for the day it is needed.

## How to ask

- The user's language, short and simple.
- One round at a time (three or four questions). Wait for the answers before the next round.
- Every question comes with a suggested answer, taken from what you read or from the defaults below. "I don't know yet" is a valid answer: write "Not decided yet" and move on.
- Choices go through the question tool when there is one. Open answers (a name, a folder, a hex code) are asked in plain text.
- If something can be found out by looking (colours from a logo, fonts from a site, formats from the account), look, then ask the user to confirm instead of asking them to type it.
- Before reading a folder, a drive or an account, say what you are about to open. Do not download anything without asking.

## Round 0: what can I read?

Ask once, before any other question:

> Is there anything I can read first? A brand kit, your website, the account itself, a few posts you are proud of, or an older style guide. A link or a folder is enough.

Read what they give. Note what it settles (name, tagline, palette, fonts, logo, formats, tone) and skip those questions later, confirming them in one line: "From your brand kit I took: ink #111111, paper #F5F5F0, headings in X. Right?"

## Round 1: the brand and what it posts

1. **Who is this for?** Brand or creator name, what it does in one line, tagline or sign-off if it has one.
2. **Who should watch?** The audience, and what each post is for (reach, followers, leads, sales).
3. **Language** of the content. (The language of the content can differ from the one we talk in.)
4. **Where and what:** platforms (Instagram, TikTok, YouTube Shorts, LinkedIn…) and formats (interview reels, animated explainers, carousels, photo posts, covers).

## Round 2: the look

1. **Style in a sentence.** What should it feel like, and what should it never look like? Two or three accounts or posts they admire help more than adjectives. Ask whether those are the house style or only a reference.
2. **Colours.** Hex values for background, text and one accent, and any colour that is banned. If they have none, propose a palette from the logo or site and show it.
3. **Fonts.** Headline, body, labels, subtitles. Ask whether the files are installed on this machine. If they have none, propose a pairing and show a sample.
4. **Logo and closing.** Where the logo files are, and how a video ends (end card, logo, call to action, nothing).

## Round 3: the material

1. **Where footage and photos come from.** A local folder, a drive, a media library, a phone, a client. Get the exact path or link, and whether the files are camera originals or exports.
2. **What else is allowed.** Stock footage, public-domain archive, AI-generated images or video, AI voice. For each: yes, no, or only with permission each time.
3. **What is off limits.** People, clients, topics, competitors, material with rights problems, children's faces, claims the brand may not make.
4. **Sound.** Where music comes from (a library, a licence, a fixed track), and whose voice narrates if anything is narrated.

## Round 4: how the work moves

1. **Who approves,** and who publishes. Where drafts are uploaded for review, if anywhere.
2. **Where finished files go,** and how they are named.
3. **How to work with you.** Language, how much to ask before deciding, how often to report on long jobs.

## Round 5: the tools on this machine

Only if they make video, covers or carousels. This round is a check, not a question.

1. Say you are going to check which editing tools are installed, and that it installs nothing.
2. Run `bash <this skill's folder>/scripts/check_tools.sh "<Font 1>" "<Font 2>"` with the fonts from round 2.
3. Tell the user, in plain words, what is ready and what is missing, and what each missing thing is for ("without a speech-to-text tool I cannot make subtitles"). Give the install command for each.
4. Ask before installing anything. One yes covers the list you showed, nothing more.
5. Ask what else they already pay for or use: a transcription or voice clean-up service, a voice service, a music library, a media library, a review tool, After Effects or another editor. Do not suggest buying anything; say what the free route is and what it loses.
6. Write the result into section 15 of the guide: each tool, what it is used for, and what is missing.

On a later job on a different machine, run the check again before the first render.

## Not asked now

These wait until the first job that needs them. Ask then, write the answer into the guide, and do not ask again.

| Topic | Ask when |
|---|---|
| Posting calendar, series, how many posts a week | the first plan |
| Cover types, one per series | the first cover |
| Subtitle standard (font, size, position, one or two lines, outline, highlight) | the first video with speech |
| Name card / lower third (ready-made files or drawn) | the first interview |
| Length, pace, hook, how a reel ends | the first reel |
| Grade per camera or per person | the first graded shot; show a still and ask |
| Music level, voice clean-up | the first mix |
| Caption voice, emojis, hashtags, sources in the caption | the first caption; if they have past captions, read ten and describe the voice back to them |
| Other skills and tools on this machine | when one is needed; record what each is for |

## Writing the guide

- Fill `guide-template.md`. Keep its section numbers so that briefs can point to them.
- Write in the user's language. Quote the user's own words for the north line if they said something sharp.
- Record the date and "from the first interview" next to each answer that came from the user, and "taken from <source>" next to what was read.
- Delete sections for formats they do not make. Keep "Not decided yet" where they have not chosen.
- No secrets in the guide: no passwords, tokens or private links meant for one person.
- Ask where to save it: this project's folder (suggested) or `~/.claude/content-guide/<brand>.md` to use it from any folder.

## Setting up again

If the user asks to redo the setup, read the existing guide first and ask only about what they want to change. Never overwrite a guide without showing what will change. Move the old version next to it as `CONTENT-GUIDE.previous.md`.
