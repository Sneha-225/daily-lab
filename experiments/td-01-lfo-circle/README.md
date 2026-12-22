# TouchDesigner 01 · LFO circle

A circle that glides left ↔ right, driven by an LFO CHOP.

![LFO circle](lfo-circle.gif)

**Network:** `circle1 (Circle TOP) → null1 (Null TOP)` for the image, `lfo1 (LFO CHOP) → null2 (Null CHOP)` for the motion.
null2's channel is linked to circle1's **Center X** as a CHOP Reference: `op('null2')['chan1']`.
LFO: frequency 0.5, amplitude 0.4, so the circle stays inside the frame (-0.4 … 0.4).

**Open it:** download `L2_LFO_Circle.toe` and open it in TouchDesigner (2025 build). Press play on the timeline.
