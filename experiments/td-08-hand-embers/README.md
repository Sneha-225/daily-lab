# Day 8 · TouchDesigner: embers that follow my finger

![hand embers](hand-embers.gif)

A field of 625 dots that glow and grow around my index fingertip. Day 5 (fingertip tracking) + Day 7 (instancing) in one network: each dot measures its distance to my finger and gets bigger and hotter the closer it is.

## Network

```
hand_tracking (MediaPipe) → math1 → lag1 (0.15, smooth glide) → null9 (fingertip x, y)
grid1 (Grid SOP, 25 × 25) → sopto1 (SOP to CHOP: tx ty tz)
sopto1 → express1 (size from distance to fingertip) → select2 (rename → scale) → NullScale
merge1 (sopto1 + NullScale) → geo1 Instance: Translate tx ty tz, Scale scale
constant1 (Constant MAT) → geo1 material;  cam1 + geo1 → render1
```

Size expression in express1 (one value per dot):

```
1.8 - min(1.4, math.hypot(tx - finger_x*3, ty - finger_y*3))
```

## What I learned

- **SOP to CHOP** turns shape points into numbers, so each instance can get its own size.
- A **Lag CHOP** smooths values over time. It doesn't work on a list of 625 dots (it smears them into each other), but it works well on the fingertip itself.
- If the effect lands in the wrong place, check what range the input already has. My fingertip was already centred, so subtracting 0.5 again shifted everything.
- Save a copy every time something works. I lost an hour of changes today and was saved by the last save.
