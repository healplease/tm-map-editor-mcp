# Orientation, Connection & Item Math

All facts verified empirically on Official Summer/Fall 2025 maps 01–15
(evidence in `research/official-maps/00-PROTOCOL.md`).

## Directions

```
0 = North = −Z      1 = East = +X      2 = South = +Z      3 = West = −X
Face offsets: N (0,-1)  E (+1,0)  S (0,+1)  W (-1,0)  (Δx, Δz)
```

### Law 1 — direction opposes travel
`direction = (travel + 2) % 4` for gates (start, checkpoint, finish,
multilap) and, by the same convention, for every asymmetric block: a
`RoadTechSlopeBase` placed dir=1 has its HIGH end to the WEST.
Exception: `GateExpandable*` wall gates are bidirectional; their direction
field does not encode travel.

### Law 2 — world faces
`get_block_info` returns clips/spawn in the local dir=0 frame.
World face of local face F when placed at direction D:

```
world = (F + D + 2) % 4        # verified on tilt curves, slopes, loops
```

Practical recipe for chaining block B after block A:
1. `get_block_info(A)` → local open faces (clips > 0) and per-unit offsets.
2. Rotate each face by `(D_A + 2) % 4`; rotate unit offsets likewise around
   the anchor.
3. The exit cell = unit cell + face offset. Place B so one of ITS rotated
   open faces points back at A's exit face, at the matching Y (below).

## Vertical clip levels (which Y the flat neighbor goes at)

| Piece type | Flat road connects at |
|---|---|
| Flat pieces (Straight, Curve1-5, Checkpoint…) | anchor Y both ends |
| `SlopeBase` (1×1×1, 1-Y ramp) | low end anchor Y, high end anchor+1 |
| `SlopeStart2x1` / `SlopeEnd2x1` (1×2, gentle 1-Y) | low end anchor Y, high end anchor+1. Local frame: low clip SOUTH |
| `Slope2Start` / `Slope2Straight` / `Slope2End` | 1 Y per cell; Start = bottom of the grade, End = top; anchor at LOW corner |
| `Slope2Start2` / `Slope2End2` (steep, 2 cells long) | 2 Y per cell (±4 Y in 4 cells when chained) |
| `SlopeBaseCurve2Left/Right` (2×2×2 corner) | entry low anchor Y, exit high anchor+1; name reads in CLIMB direction |
| `Slope2BaseCurve2Left/Right` (2×2×3 corner) | drops/climbs 2 Y |
| `ChicaneX2/X3Slope*` (lane-jog climbs) | 1 Y per cell; X3 is 2×4×3, entry clip y+0, exit y+3 |
| `TiltTransition*Up*` (enter bank) | flat side clips at ANCHOR Y |
| `TiltTransition*Down*` (exit bank) | flat side clips at ANCHOR+1 |
| Tilt straights/curves | 2 Y-cells tall (SnowRoad tilt: 3 cells) |
| `DiagRightLoop6X` (3×6×1 half-loop) | entry clips y+0, exit clips y+5, shifted 1 cell sideways |
| `DiagRightLoop11X` (4×11×2 half-loop) | entry y+0, exit y+10 |

Slope naming mnemonic: **Start = where the slope starts as you climb
(bottom); End = top.** For a downhill run place End (top) first, then
Straights (−1 Y each), then Start (bottom).

A clean **1-Y ledge drop** needs no slope at all: butt two flat straights
with anchor Y differing by 1 (car drops 8 units off the edge).

## Multi-cell anchoring

Blocks anchor at their min-corner in the local frame. Curve2 = 2×2,
Curve3 = 3×3, Curve4 = 4×4, Curve5 = 5×5 (occupies only the diagonal band —
corner cells stay usable). Verify any doubt with `get_block_info` `size` +
`units[]` (per-cell clip locations).

## Items (free objects)

Positions are float game units; rotations are radians.

- Grid mapping: `grid_x = floor(x/32)`, `grid_z = floor(z/32)`,
  **`block_y = floor(y/8) + 8`** (items at ground level have y≈8, not 72).
  Items rest 0–3 units above the nominal surface.
- Item **yaw**: axis matters, sign doesn't (gates fire both ways).
  yaw ≈ 0 or π → gate crosses a N/S route; ±π/2 → E/W; ±π/4 → diagonal lanes.
- Flush-on-slope angles (choose pitch when the gate's LENGTH axis climbs,
  roll when its WIDTH axis climbs):
  - Slope2 faces: atan(1/2) ≈ **0.4636**
  - Gentle 2x1 slopes / TrackWall grades: ≈ **0.2165**
  - Wallride faces: 0.9–1.45 (near vertical)
  - Horizontal gate (crossed flying vertically): pitch ±π/2
  - Compound slopes (tilt transitions, terrain): combine pitch AND roll.
  - `pitch=roll=π` is the same as a yaw flip — normalize before comparing.
- Waypoint items: `GateCheckpoint{Left,Center,Right}{8,16,32}m(v2)`,
  `GateFinish32m`, `GateStartRight16m`… Butt 32m segments into wide walls
  (64/128/160/192 m lines are common in official maps).
- Boost items: `GateSpecial24mBoost` / `GateSpecial32mBoost`; official maps
  stack them at CP items (same x/z/yaw, ~7 units lower) = boost-coupled CP.

## find_waypoints output

- `source: "block"` entries use grid coords + direction (law 1 applies).
- `source: "item"` entries use game units + yaw/pitch/roll (mapping above).
- Entries at (-1,0,-1) are FREE-PLACED blocks (no grid coords available).
  A whole map can be built free-form (Summer 2025-12): then item waypoints
  are your only route anchors.
- Wide finishes = two adjacent finish blocks → expect duplicate waypoints.
