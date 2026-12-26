# Day 5 · TouchDesigner: your fingertip moves the circle

![fingertip circle](fingertip-circle.gif)

On Day 1 an LFO moved the circle. Today MediaPipe hand tracking moves it: the circle follows my index fingertip over a blurred webcam.

## Network

```
hand_tracking (MediaPipe) → select1 → math1 → null9 ──(CHOP reference)──▶ circle1 Center X / Y
circle1 + blurred webcam → Composite (Over) → Null
```

- **select1**, Channel Names: `h1:index_finger_tip:x h1:index_finger_tip:y` (h1 = first hand)
- **math1**, Range: from `0 1` to `-0.5 0.5` (MediaPipe gives 0–1, the Circle TOP centre is around 0)
- **circle1**, Center X: `op('null9')['h1:index_finger_tip:x']`, Center Y: `op('null9')['h1:index_finger_tip:y']`

## What I learned

- A parameter needs **one channel**, `op('null9')['name']`, not the whole CHOP `op('null9')`. Without the channel name the box turns red.
- When no hand is visible, MediaPipe sends 0, which the Math CHOP turns into -0.5. That's why the values sat at -0.5.
- Math CHOP Range is the "translator" between tracking numbers and screen positions. Flip the To Range to invert an axis.

## Open it

The file needs the [mediapipe-touchdesigner](https://github.com/torinmb/mediapipe-touchdesigner) `toxes/` folder next to it.
