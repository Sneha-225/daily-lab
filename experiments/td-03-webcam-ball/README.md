# TouchDesigner 03 · Webcam + gradient ball

The live webcam, blurred, darkened and mirrored, with the flowing gradient ball from [day 2](../td-02-noise-gradient/) gliding over it. First day working with live video.

![Webcam + gradient ball](webcam-ball.gif)

**Network**
- `videodevin1 (Video Device In) → blur1 (Blur) → level1 (Level, darker) → flip1 (Flip X, mirror)`: the camera layer, kept soft and dark so the ball stands out.
- `comp1 → null4`: the gradient ball (Noise + Ramp + Lookup, masked by the LFO-driven circle).
- `comp2 (Composite TOP, Over)`: the ball on top of the camera.

**Notes**
- The free (Non-Commercial) licence caps images at 1280 px, so the 1920×1080 camera comes in at 1280×720. The yellow warning is harmless.
- The gradient follows `absTime` (the real clock) and the LFO follows the timeline: if the timeline is paused, the colours keep flowing but the ball stops.

**Open it:** download `L4_Webcam.toe` and open it in TouchDesigner (2025 build). Allow camera access, then press play.
