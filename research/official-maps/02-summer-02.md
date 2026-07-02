# Summer 2025 - 02  (blocks: 1676, items: 866, map 48×40×48)

## Theme / one-line description
Dirt canyon climb-and-plunge: tech start on an elevated TrackWall causeway,
tilted dirt CP, hillside open-dirt traverse, steep switchback climb to y19,
then a 2-wide steep platform-dirt downhill with block turbo pads into a 2-wide
finish that runs out into a pond. Canyon walls are 1421 DecoWall* blocks.

## Waypoints (route order; all BLOCKS, no item waypoints)
| # | Type | Name | Pos (x,y,z) | dir | travel dir |
|---|------|------|-------------|-----|------------|
| 0 | Start | `RoadTechStart` | (26,14,12) | 0 (N) | South (2) |
| 1 | CP | `RoadDirtCheckpointTiltLeft` | (24,13,15) | 1 (E) | West (3) |
| 2 | CP | `OpenDirtRoadCheckpointSlope2Left` | (21,16,21) | 3 (W) | East (1) |
| 3 | CP | `OpenDirtRoadCheckpointSlope2Right` | (29,19,21) | 0 (N) | South (2) |
| F | Finish | `PlatformDirtFinish` ×2 | (28,10,35)+(29,10,35) | 0 (N) | South (2) |

Direction-flip rule re-confirmed on all 5 gates: travel = (dir+2)%4. E.g. CP2
(21,16,21) is fed from the west by the climbing curve at (19,14,20) and exits
east to (22,16,21), yet dir=3(W). **Wide finishes are built from TWO adjacent
finish blocks side by side** — find_waypoints returns both.

## Route trace (start → finish)
1. **Elevated tech start (heading South).** `RoadTechStart` (26,14,12) →
   `RoadTechToRoadDirt` (26,14,13). The start road stands on a `TrackWall`
   causeway: `TrackWallDeadendRoundPillar` + `TrackWallStraightPillar` stacked
   at (26,9..13,12..13) — TrackWall `*Pillar` variants are the support-column
   version of wall pieces, stacked every Y from ground to road level.
2. **Tilted right-hander onto the wall-top road (y13, z14–15).**
   `RoadDirtTiltTransition2DownLeftCurveIn` (25,13,14) drops one Y-step and
   banks the car into a west-heading tilted road along z=15:
   **CP1 `RoadDirtCheckpointTiltLeft` (24,13,15)** — a checkpoint in a
   *TiltLeft* road variant, mid-bank — then `RoadDirtTiltTransition2UpRight`
   (22,13,15) untilts. The whole z=15 row rides on `TrackWallCurve2Pillar` /
   `TrackWallStraightPillar` stacks (x21–25, y9–12).
3. **Wall end, dirt shelf turn (y13).** `TrackWallToRoadDirt` (21,13,15) ends
   the causeway; the car sweeps left across DecoPlatformDirt shelf pieces
   (`DecoPlatformDirtCurve2In` (21,13,17), `DecoPlatformDirtBase` (20,13,18))
   hugging a tall DecoWall cliff (stacks at x15–16 up to y17), landing on
   `PlatformDirtToDecoWall` (19,13,17) / `OpenDirtRoadStraight` (19,13,18)
   heading South.
4. **Climbing left curve to CP2 (y13→y16).** `OpenDirtRoadSlope2Start`
   (19,13,19) starts the climb; `OpenDirtRoadCurve2Slope2DownLeft` (19,14,20)
   (2×2, x19–20/z20–21) climbs 2 Y-steps while turning left to East-heading —
   slope blocks anchor at their LOW corner — delivering onto
   **CP2 `OpenDirtRoadCheckpointSlope2Left` (21,16,21)**, a laterally-sloped CP
   on the hillside.
5. **Hillside traverse East (y15–16, z18–21).** `OpenDirtRoadToZoneCenterTilt2Left`
   (22,16,21) opens onto a platform-dirt shelf: `PlatformDirtSlope2Straight`
   (23,16,21), `PlatformDirtSlope2Start` (23/24,15,20), `PlatformDirtCurve2In`
   (23,15,19)+(24,15,18), `PlatformDirtBase` (24,15,19) — a side-hill apron the
   car crosses diagonally; `OpenDirtRoadToZoneCenter` (25,15,19) funnels it back
   onto a road heading East.
6. **Steep switchback climb (y15→y19 over 3 cells).** `OpenDirtRoadSlope2Start2`
   (26,15,19) (steep "2" variant) → tight 1×1 slope-curves
   `OpenDirtRoadCurve1Slope2DownRight` (28,17,19) + `OpenDirtRoadCurve1Slope2UpLeft`
   (28,17,20) form a climbing S; `OpenDirtRoadCurve1Slope2DownRight` (29,19,20)
   tops out turning South into **CP3 `OpenDirtRoadCheckpointSlope2Right`
   (29,19,21)** at y19 — the summit, 5 Y-steps above the start.
7. **Summit ledge (z22–25, y19).** `OpenDirtRoadToZoneCenterTilt2Right`
   (29,19,22) → `PlatformDirtTiltTransition2DownRight` (29,19,23) widens the
   line onto a 2-wide platform ledge (with `PlatformDirtBase` (29,21,25) as an
   overhang/scenery lip above).
8. **Steep 2-wide plunge (z26→32, y19→y10, heading South).** Parallel columns
   x=28 and x=29: `PlatformDirtSlope2End2` (28/29,19,26) — verified footprint
   1×3×2 (2 cells long, drops 2 Y-steps per cell, y-size 3) — then
   `PlatformDirtSlope2Straight` pairs at y17 z28, y15 z29, y13 z30, y11 z31,
   ending `PlatformDirtSlope2Start` (28/29,10,32). Total drop: 9 Y-steps
   (72 game units) in 7 cells.
9. **Turbo → finish → splash.** Flat run-out `PlatformDirtSpecialTurbo`
   (28/29,10,33) — turbo as a BLOCK (platform variant), not an item — then
   `PlatformDirtBase` (28/29,10,34) and the twin **`PlatformDirtFinish`
   (28/29,10,35)**. Beyond, a `WaterDirtRampRoadStraight/CurveIn/CurveOut`
   pond strip at (24..33, 9, 36–38) catches the car after the line.

Surface order: tech → dirt (tilted, on wall) → open dirt (hillside) →
platform dirt (steep) — a dirt map with a 1-block tech intro. No jumps; all
elevation via Slope2/Slope2*2 chains. Banking via Tilt2/TiltTransition2 blocks.

## Block families histogram (1676 total; substring counts, overlaps exist)
- Deco* 1493 — **DecoWall* 1421** (canyon walls: stacked DecoWallBasePillar),
  DecoCliff* 25, DecoPlatformDirt* rest
- Structure* 60 (screen/scaffold supports), Technics* 14 (`TechnicsScreen6x1StraightX3` jumbotrons)
- Platform* 55 (route descent + shelf), TrackWall* 31 (start causeway + pillars)
- OpenDirt* 13 (climb), RoadDirt* 5, RoadTech* 2, Water* 22 (finish pond)
- OpenTech 0, Rally 0

## Gameplay items
No effect items. The only speed element is the `PlatformDirtSpecialTurbo`
block pair before the finish (blocks, not items — search `Special` in block
names, not the item list).

## Scenery patterns
- 866 items: **637 named exactly `Summer`** (seasonal vegetation/decal cluster
  items sprinkled over canyon walls at all heights), 164 `*Tree*`
  (`PalmTreeDirtMedium`), 78 `CactusMedium/*`. No flags, rocks, or bushes.
- Canyon look = massive DecoWallBasePillar stacks (85% of all blocks) forming
  sheer walls each side of the route, topped with DecoCliff10Dirt* rims and
  DecoPlatformDirtBase mesas.
- `TechnicsScreen*` screens hang at y26 above the descent for stadium flavor.

## Lessons for building
- Two adjacent finish blocks make a wide finish line (both are real waypoints).
- Turbo/boost on dirt maps can be a platform block (`PlatformDirtSpecialTurbo`)
  placed as the last 1–2 cells before the finish after a big descent.
- Steep descents chain: `Slope2End2` (top, 2 cells, −2Y/cell) →
  `Slope2Straight` × n (−2Y each) → `Slope2Start` (bottom). Anchor Y is always
  the LOW corner of the block; footprint of *2 pieces is 2 cells long, y-size 3.
- CPs are habitually placed on non-flat variants: `CheckpointTiltLeft` (banked),
  `CheckpointSlope2Left/Right` (side-slope) — pick the CP variant matching the
  segment's tilt instead of flattening.
- Elevated start idiom: road on top of `TrackWall*Pillar` stacks (wall +
  built-in support columns), entered/exited via `TrackWallToRoadDirt`.
- Tilt (banking) enters and exits via `TiltTransition2Up/Down{Left,Right}`
  blocks, optionally fused with a curve (`...DownLeftCurveIn`).
- 1×1 `Curve1Slope2*` open-dirt pieces can stack into a 3-cell switchback that
  gains 4 Y-steps — the compactest climb pattern seen so far.
- Scenery density inverts route density: 97% of blocks/items are decoration;
  the drivable line is only ~40 blocks.
