# Put this on GitHub in 5 minutes

Two ways — pick one. **Option A** is the fastest; **Option B** keeps a local copy.

---

## Option A — upload in the browser (no terminal)

1. Go to <https://github.com/new>.
2. Repository name: `upsc-prelims` · Visibility: **Public** (needed for free Pages) · **Create repository**.
3. On the empty repo page click **uploading an existing file**.
4. Drag **everything from this folder** in — including `.nojekyll`, `.gitignore`, `.github`, `downloads/`, `index.html`.
   * Hidden files matter: if your file picker hides them, use Option B.
5. **Commit changes**.
6. **Settings → Pages → Build and deployment → Source: `GitHub Actions`** (the included workflow will deploy on the next push). If you prefer no Actions: set **Source: Deploy from a branch → main → / (root)** and save.
7. Wait ~1 minute. Your app is live at:

```
https://<your-username>.github.io/upsc-prelims/
```

8. Open that link on your phone → **Add to Home screen**.

---

## Option B — terminal (recommended, keeps everything including hidden files)

```bash
cd repo                       # this folder
git init -b main
git add -A
git commit -m "UPSC Prelims study app: notes, 3957 PYQs, 530 mocks, CSAT, AI mentor"
git remote add origin https://github.com/<your-username>/upsc-prelims.git
git push -u origin main
```

If GitHub asks for a password, use a **Personal Access Token** instead:
<https://github.com/settings/tokens> → *Generate new token (classic)* → tick **`repo`** → copy the token → paste it as the password.
(Or install the `gh` CLI once: `gh auth login`, then `gh repo create upsc-prelims --public --source=. --push`.)

Then enable Pages: **Settings → Pages → Source: GitHub Actions** (or `main` / root).

### Using the helper script

```bash
chmod +x push.sh
./push.sh https://github.com/<your-username>/upsc-prelims.git
```

It initialises the repo if needed, commits, sets the remote and pushes.

---

## After it is live

| Task | How |
|---|---|
| Install on phone | Open the Pages URL → Chrome **⋮ → Add to Home screen** / Safari **Share → Add to Home Screen** |
| Update the app | Replace `index.html`, bump `CACHE` in `sw.js` (e.g. `v4` → `v5`), commit and push |
| Download the file | Pages URL + `/index.html` → **⤓ Download raw file**, or clone the repo |
| Keep it private | Repo **Settings → General → Danger Zone → Change visibility → Private** (Pages then needs a paid plan; the downloaded file still works) |
| Custom domain | **Settings → Pages → Custom domain** |

## Troubleshooting

- **404 on Pages** — check that `index.html` sits at the **root** of the branch, and that the Pages source is set.
- **Page loads but is blank** — hard-refresh; the service worker may be serving an old copy. Bump `CACHE` in `sw.js`.
- **"Add to Home screen" missing** — the site must be served over **https** (the Pages URL is), not opened as a local file.
- **AI says "set up your mentor"** — expected: the public copy ships key-free. Paste your key once; it stays in your browser.
