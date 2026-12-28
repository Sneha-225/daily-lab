# Day 7 · TouchDesigner: instancing, 100 circles on a grid

![instancing](instancing.gif)

One circle, drawn 100 times. A Grid SOP gives 100 positions, and the Geometry COMP draws a copy of the circle at each one (instancing). An LFO makes all 100 breathe together.

## Network

```
grid1 (Grid SOP, XY plane, 10 × 10, size 3)
   │  Instance OP
   ▼
geo1 (Geometry COMP, Instancing On, Translate = P(0) P(1) P(2))
   └─ inside: circle1 (Circle SOP, Display + Render flags on)
constant1 (Constant MAT, coral)  ──▶ geo1 › Render › Material
cam1 (Translate 0 0 5) + light1 + geo1 ──▶ render1 (Render TOP)
lfo1 (0.5 Hz) ──▶ circle1 Radius = 0.08 + op('/project1/lfo1')['chan1'] * 0.04
```

## What I learned

- **Instancing** = one shape plus a list of positions → many copies, cheap to draw.
- A SOP needs the **Render flag** on, not just Display, or the Render TOP shows nothing. Display only shows it in the node's own preview.
- Dragging inside a Camera's preview moves the camera. Reset Rotate and Pivot to 0 if the render goes empty.
- Shapes (SOPs) have no colour. Colour comes from a **material** (MAT) set on the Geometry COMP.
