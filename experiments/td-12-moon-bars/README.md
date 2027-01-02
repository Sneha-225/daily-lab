# Day 12 · TouchDesigner: moonlight over Milan, as bars

![moon bars](moon-bars.gif)

90 bars, one for each day from 1 December 2026 to 28 February 2027. The taller the bar, the more moonlight that day. The data comes from my Muhurta Milan project.

## How it works

`moon_bars` (table) → `DAT to CHOP` → `Null` → instances on `geo1` → `Render` → `Over` (with the labels) → `OUT`

| Column in the table | What it does |
|---|---|
| `tx` | left to right: which day |
| `ty` | up and down, so all the bars stand on the same line |
| `height` | how much moonlight |

The title, days, months and full moons come from a second table, `labels.csv`, read by one Text TOP.

The bars rise for 3 seconds, stay for 5, then start again. This is the expression on the Y scale of `geo1`:

```
max(0.001, min(1, absTime.seconds % 8 / 3))
```

## What I learned

- **A table can become a picture.** Each row is one bar, so 90 rows make 90 bars from a single box.
- **The pivot decides where things grow from.** At `-0.75`, the bars rise from their bottom line, not from the middle.
- Labels can be data too: one table places all the words.

## To open it

Download the .toe file and both .csv files. If the tables look empty, click `moon_bars` and `labels` and choose the files again in **File**.
