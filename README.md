# UPSC Prelims — Complete Study App

One self-contained HTML file that holds **all ten subjects, 2,298 exam points across 159 topics, 3,957 previous-year questions (1995–2026), 530 mock MCQs, 61 CSAT questions and an AI mentor**. No server, no build step, no login. Open it, and everything works offline.

<p align="center">
  <img src="icon.svg" width="96" alt="UPSC Prelims app icon">
</p>

---

## Open it on your phone (2 taps)

1. Open **https://YOUR-USERNAME.github.io/YOUR-REPO/** in Chrome (Android) or Safari (iOS).
2. Tap **⋮ → Add to Home screen** (Android) or **Share → Add to Home Screen** (iOS).

It now behaves like an app: full screen, its own icon, and it keeps working with no internet after the first load.

**Or download the file itself:** open `index.html` → tap the **Download raw file** icon (⤓) → the file lands in your Downloads. Open it with any browser — that copy works fully offline and needs no network at all.

---

## What's inside

| Area | What you get |
|---|---|
| **Notes** | 10 subjects · 159 topics · 2,298 points. Every topic has a numbered **core** layer, a **Reference table** where one exists, an **Exam angle** line, and an **In detail** layer of 6–9 deeper points. |
| **Topic index** | Every topic UPSC has actually asked, 1995–2026, with frequency, first/last year, and a dossier that pulls matching notes + every question on that topic. |
| **Practice** | Attempt any year **1995–2026** as a real paper (with official keys), take one of **11 mock sets (530 MCQs)** with explanations, or drill a single subject. |
| **CSAT** | Paper II practice: comprehension passages, numeracy, series, coding, syllogism, data interpretation — with worked answers. |
| **Flashcards** | 899 cards auto-built from the bolded terms and table rows in the notes, filterable by subject. |
| **AI Mentor** | Answers from *your* notes first (it retrieves the three closest topics, shows "Notes used"), then general UPSC knowledge. Add your own API key once. |
| **Navigation** | A global **← back** button (plus <kbd>Alt</kbd>+<kbd>←</kbd>), breadcrumb, progress bars, dark mode, and a layout that works from a 360 px phone to a desktop. |

## Study flow that works with this app

1. **Home → "Where the questions actually come from"** — start with the highest-frequency subject.
2. **Notes → pick a topic → Mark as revised.** The sidebar fills up as you go.
3. **"Practise this topic"** right from the topic page — 5–40 real questions on exactly what you just read.
4. **Practice → mocks** once a week, timed at 1 minute per question. Log every wrong answer with the reason.
5. **CSAT** 20 minutes daily. Comprehension alone usually clears the cut-off.
6. **The day before:** Topic index → bookmark list → flashcards.

---

## Set up the AI Mentor (optional, 60 seconds)

The hosted copy ships **without** an API key, so nothing of yours is public.

1. Get a key at [openrouter.ai/keys](https://openrouter.ai/keys) (one key, many models, has free-ish options) — or use OpenAI / Anthropic / Gemini.
2. In the app: **AI Mentor → Set up your mentor** → paste the key → **Save and start**.
3. The key is stored **only in your browser's localStorage**. It is never uploaded anywhere except the provider you chose.

Default model: `deepseek/deepseek-chat`. Any OpenRouter model id works — type it in the model box (`openai/gpt-4o-mini`, `anthropic/claude-haiku-4.5`, …).

> ⚠️ **Never commit a real key into `index.html` and push it.** This repo is meant to stay key-free. If you build a private copy with a key baked in, keep that repo private and delete the key from your provider dashboard before sharing the file.

---

## Repo contents

```
index.html                  the whole app (single file, ~2.6 MB)
manifest.webmanifest        install metadata (name, icon, theme)
sw.js                       service worker → offline after first load
icon.svg                    app icon
.nojekyll                   tells GitHub Pages to serve files as-is
                            (Pages is set to deploy from the main branch, root folder)
downloads/
  UPSC_Prelims_Complete_Notes.pdf / .docx       printable handbook
  UPSC_Prelims_PYQ_..._Questions_and_Answer_Key.pdf / .docx
  UPSC_Prelims_PYQ_1995-2026_Structured.xlsx    sortable question bank
  UPSC_Prelims_Topic_Frequency_Analysis.pdf     where the marks are
  UPSC_Prelims_Repeated_Questions.pdf           questions asked again and again
  upsc_prelims_1995-2026.json                   raw bank, 3,976 questions
GITHUB_SETUP.md             step-by-step push + Pages guide
push.sh                     one-command push helper
```

## Editing the app

`index.html` is generated, but it is plain HTML + CSS + JS with the data injected as a JSON blob (`DATA`, `S`, `Q`, `MOCKS`, `CSAT`, `TIDX`). You can edit it by hand — search for `function viewNotes()` or the `:root{` CSS tokens.

If you keep the source modules, rebuild with:

```bash
python3 work/build_app.py      # writes output/UPSC_Prelims_Study_App.html
```

## Notes on accuracy

- Content is written for **what UPSC actually asks**, in plain language, with "Exam angle" callouts.
- **Live figures** (GDP rank, repo rate, outlays, COP hosts, medal counts, index ranks) move — every one is marked *"re-check closer to the exam"* in the app. Treat those as prompts to verify, not settled facts.
- This is personal study material, not an official UPSC product. Cross-check anything you plan to rely on.

## License

- **App code** (HTML/CSS/JS): MIT — see [LICENSE](LICENSE).
- **Notes, questions and compilations**: free for personal study use; please don't resell them.
- Previous-year questions are reproduced for study purposes and belong to the original examining body.

---

Built as a single file on purpose: no dependencies to rot, no server to pay for, no account to lose. If it opens in a browser, it works.
