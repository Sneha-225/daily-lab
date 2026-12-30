# Day 9 · TouchDesigner: circles that pulse to my voice

![voice pulse](voice-pulse.gif)

Two circles that react to my voice through the laptop microphone. When I speak they grow, when I stop they shrink back softly. (The GIF has no sound.)

## Network

```
audiodevin1 (Audio Device In) → analyze1 (RMS Power = loudness)
→ math1 (× 3, + 0.1) → lag1 (smooth) → null1
null1 → circle1 radius
null1 × 1.5 → circle2 radius
circle1 + circle2 → comp1 (Composite, Add)
```

Radius expression in circle2:

```
op('null1')['chan1']*1.5
```

## What I learned

- Sound is just a number that keeps changing. Once I have that number, it can control anything: size, colour, blur or speed.
- **Analyze CHOP** set to RMS Power turns a wiggling sound wave into one number, the loudness.
- In **Math**, + 0.1 keeps the circle visible when it's quiet, and × 3 decides how strongly it reacts.
- **Composite** set to Add mixes the colours like light: red + dark blue = pink.
