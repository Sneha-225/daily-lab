# Daily Lab

One small thing every day: a sketch, a gesture study, or a bit of interaction code. Each one is made in about 20 minutes and published the same day.

**See it live:** the gallery page of this repo on GitHub Pages.

## What's inside
- `days/`: one image per day, mostly iPad sketches
- `experiments/`: small interactive pieces you can open in a browser
- `days.json`: the list that the gallery reads

---

## For me: the daily routine (2 minutes after sketching)
1. Finish the 20-minute sketch in Procreate.
2. Share → Save as JPEG → AirDrop it to the Mac.
3. Drag it into `daily-lab/drop/`.
4. Double-click **Ship Today.command** and type one line about what you made.

That's it: the image gets resized, added to the gallery, committed and pushed. Today is green.

To ship a code experiment instead: `./ship -l experiments/002-name "one line"`

## Connect GitHub (once, ~10 minutes)
1. Create an account at github.com if you don't have one. Pick a username that looks professional on a CV.
2. Settings → Emails: tick **Keep my email addresses private** and copy the `…@users.noreply.github.com` address.
3. Settings → SSH and GPG keys → New SSH key. Paste the output of this command in Terminal:
   `cat ~/.ssh/id_ed25519.pub`
4. Create a new **public** repository named `daily-lab`. Leave it empty: no README.
5. Double-click **Ship Today.command** once. It asks for your username and the noreply email, then pushes.
6. In the repo: Settings → Pages → Source "Deploy from a branch", branch `main`, folder `/ (root)`. Your gallery goes live at `https://USERNAME.github.io/daily-lab/` a minute later.

## Rules that keep the graph honest
- A square only turns green if the commit email matches one on your GitHub account. That's why setup asks for the noreply address.
- Ship real work only. No empty or back-dated commits. A recruiter who clicks a green day should find a real sketch.
- If you miss a day, the next day is still day N+1. The count tracks days shipped, not an unbroken streak.
