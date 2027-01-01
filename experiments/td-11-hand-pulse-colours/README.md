# Day 11 · TouchDesigner: Hand Pulse in ocean blue

![hand pulse, ocean](hand-pulse-ocean.gif)

The same 625 dots as [day 10](../td-10-hand-pulse), now in water colours and with a longer, softer tail.

## What changed

| Node | Setting | Before | Now |
|---|---|---|---|
| constant1 (MAT) | Color | `1 · 0.227 · 0.168` | `0.168 · 0.518 · 0.875` |
| geo1 | Instance colour B | empty | `scale` |
| level1 | Opacity | `0.9` | `0.94` |

## Four colour moods in the browser

[`colour-moods.html`](colour-moods.html) is a small web page that copies the dots in four colours: fire, ocean, soft pink and lavender. It helped me choose a colour before touching the real file. Download it and open it in any browser.

## What I learned

- **One colour can become many.** The same blue turns turquoise when it is bright and navy when it is dim.
- Blue has to fade with distance too, like red and green. Before this, the small far dots looked purple.
- **A tiny number changes the feeling.** From 0.9 to 0.94, a short tail turns into water.

## To open it

It needs the [MediaPipe plugin for TouchDesigner](https://github.com/torinmb/mediapipe-touchdesigner). Put the .toe file next to the plugin's `toxes` folder.
