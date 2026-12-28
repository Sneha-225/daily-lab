# Day 6 · TouchDesigner: feedback trails that follow your hand

![hand trails](hand-trails.gif)

Day 4's feedback loop + Day 5's fingertip circle: my index finger now leaves a glowing, fading trail over a blurred webcam, like drawing with light in the air.

## Network

```
hand_tracking → select1 → math1 → null9 ──(CHOP ref)──▶ circle1 Center X / Y

circle1 → feedback1 → level1 (Opacity 0.9) → trails (Composite: Maximum) ◀── circle1
             ▲                                   │
             └──────── Target TOP = trails ──────┘

trails + blur1 (webcam) → comp1 (Over)
```

- **feedback1** copies the `trails` image every frame (Target TOP = trails)
- **level1** Post › Opacity `0.9` fades each old copy a little, which makes the tail
- **trails** uses **Maximum**: the new circle and the fading copies both stay visible

## What I learned

- **Keep MediaPipe projects next to the `toxes/` folder.** I saved the file on the Desktop and every MediaPipe node went red ("Cannot load external tox"). Moving it into the MediaPipe folder fixed it.
- The Feedback TOP's **Target TOP** is a setting, not a wire. It tells the loop which picture to remember.
- Building the trail is not enough: the final composite must take `trails`, not the plain `circle1`.

## Open it

The file needs the [mediapipe-touchdesigner](https://github.com/torinmb/mediapipe-touchdesigner) `toxes/` folder next to it.
