# TouchDesigner 02 · Noise gradient

Slowly flowing colour clouds (Noise TOP coloured by a Ramp TOP), masked into the moving circle from day 1.

![Noise gradient](noise-gradient.gif)

**Network**
- `noise1 (Noise TOP, monochrome) → lookup1 (Lookup TOP) ← ramp1 (Ramp TOP)` → `null1`: the noise picks colours from the ramp (pink → violet → red).
- Noise **Translate z** = `absTime.seconds * 0.1`, a Python expression that keeps counting up, so the clouds slowly morph.
- `lfo1 → null2` drives `circle1` Center X (`op('null2')['chan1']`, ±0.4), as in [day 1](../td-01-lfo-circle/).
- `comp1 (Composite TOP)` combines the gradient with the circle, so the colours only show inside the ball.

**Open it:** download `L3_Noise_Gradient.toe` and open it in TouchDesigner (2025 build). Press play on the timeline.
