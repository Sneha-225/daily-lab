# TouchDesigner 04 · Feedback trails

The gradient ball from [day 3](../td-03-webcam-ball/) now leaves ghost copies of itself as it glides: a Feedback TOP remembers the previous frames and fades them slowly.

![Feedback trails](feedback-trails.gif)

**Network**
- `comp2` (blurred webcam + gradient ball) → `feedback1 (Feedback TOP)` → `level2 (Level, Post › Opacity ≈ 0.9)` → `compp3 (Composite, Maximum)` → `null5`
- `comp2` also goes straight into `compp3`, so every frame = the new image + the faded memory of the old ones.
- `feedback1` **Target TOP = compp3**: this closes the loop.

**What I learned**
- *Maximum* keeps the brighter pixel, so only bright things leave trails. Trails of me (darker than the wall) disappeared; the bright ball works.
- *Multiply* only shows where two layers overlap (a lens-shaped ball). *Over* hides the trail completely.
- Level Opacity sets the trail length: 0.95 is long and dreamy, 0.8 is short.

**Open it:** download `L5_Feedback.toe` and open it in TouchDesigner (2025 build). Allow camera access, then press play.
