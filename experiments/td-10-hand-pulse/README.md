# Day 10 · TouchDesigner: Hand Pulse v1

![hand pulse](hand-pulse.gif)

625 dots that light up around my fingertip and leave a glowing trail when I move. It combines three earlier days in one file: hand tracking (day 5), feedback trails (day 6) and instancing (days 7 and 8).

## Network

```
hand_tracking (MediaPipe) → select1 (index fingertip) → math1 (centre it)
→ lag1 (smooth) → null9

grid1 (25 × 25 points) → sopto1 → express1 (distance to the finger = dot size)
→ select2 → NullScale → merge1 → geo1 (instancing) → render1

render1 → feedback1 → level1 (Opacity 0.9) → trails
render1 ───────────────────────────────────→ trails (Composite, Maximum)
```

Size of each dot, in express1:

```
1.8 - min(1.4, math.hypot(tx - finger_x*3, ty - finger_y*3))
```

(Shortened: in the file, the finger values come from `null9`.)

## What I learned

- **Feedback** shows the last picture again. With Level at 0.9 it gets a little darker every frame, and that makes the tail.
- **Composite** set to Maximum keeps the brightest pixel, so new dots always stay on top of the old glow.
- My dots were black because the material used the render as its own Color Map: a loop. Emptying Color Map fixed it.
- Setting the render's background alpha to 1 gives solid black instead of transparent.

## To open it

It needs the [MediaPipe plugin for TouchDesigner](https://github.com/torinmb/mediapipe-touchdesigner). Put the .toe file next to the plugin's `toxes` folder.
