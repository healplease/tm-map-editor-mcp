# Summer 2025 - 07  (blocks: 677, items: 934, map 48×40×48)

## Theme / one-line description
Grass-valley Dirt/Rally map: a compact loop that showcases the **RallyRoadDirt
embankment family** (twin High/Low lanes in one block) and a **grass wall-ridge
ride** across a sculpted plateau. Start elevated on a pillar, three dirt-road
laps around/over the plateau, banked-wave finish. No boost/turbo of any kind
(0 Special blocks, 0 effect items).

## Waypoints (ordered)
| # | Kind | Name | Pos | dir | Travel |
|---|------|------|-----|-----|--------|
| S   | block | `RoadDirtStart` | (43,12,20) | 1 | West (elevated on pillar) |
| CP1 | block | `PlatformDirtCheckpoint` | (36,9,24) | 1 | West |
| CP2 | block | `RoadDirtCheckpoint` | (24,9,17) | 1 | West |
| CP3 | block | `RoadDirtCheckpoint` | (21,10,29) | 0 | South |
| CP4 | ITEM | `GateCheckpointLeft16m` | game (816,38,948) → block (25,12,29), yaw 180° | — | North, on rally-high lane |
| F   | block | `RoadDirtFinish` | (33,10,20) | 3 | East |
| (CP5)| block | `RoadDirtCheckpointTiltLeft` | (27,10,20) | 3 | East, banked (just before finish) |

All block gates obey travel = (dir+2)%4. Item CP re-confirms item-Y rule:
y_game 38 → grid_y 4 → block y 12 = the `RallyRoadDirtHighStraight` cell it sits on.
No phantom waypoint on this map.

## Route trace
1. **Elevated start (y12):** `RoadDirtStart`(43,12,20)d1 travel W, standing on a
   3-high `TrackWallDeadendRoundPillar` column (y9–11) — a start podium on a
   round-capped wall pillar. `RallyRoadDirtLowToRoadDirtUpStraightX1`(42,11,20)d3
   drops the road one step onto the rally LOW lane.
2. **Rally S-jog + climb to the high lane:** `RallyRoadDirtLowCurve1`(41,11,20)d3
   W→S + (41,11,21)d1 S→W — two 1-cell low-lane curves = 1-cell southward jog.
   `RallyRoadDirtHighToLowUpCurve2Right`(39,10,21)d3 (2×2×2, x39-40/z21-22)
   carries the car from the LOW lane up onto the HIGH lane while turning W→S.
   `RallyRoadDirtHighStraight`(39,10,23)+(39,10,24)d0 run S on top of the
   embankment (1-cell blocks; embankment is inside the cell, 3 road clips on the
   N/S faces).
3. **Right-hand drop-off to CP1 (y→9):** at z23-24 the car turns right off the
   embankment down a 2-wide `PlatformDirtSlopeBase` ramp (38,9,23)+(38,9,24)d3
   onto a small dirt pad: `PlatformDirtBase`(37,9,24) with
   `PlatformDirtCurve2In`(37,9,23)d1 as an inner corner wall that catches the
   car, → **CP1** `PlatformDirtCheckpoint`(36,9,24)d1 travel W.
   (`RallyRoadDirtHighCurve2`(39,10,25)d2 continues the embankment past the
   exit as overrun/scenery.)
4. **GRASS WALL-RIDGE RIDE (the map's signature):**
   `RoadTechToRoadDirt`(35,9,24)d1 → `TrackWallToRoadDirt`(34,9,24)d3 (1×1×1,
   single road clip facing east = the road side; the other side ramps UP onto
   the wall top). From (34,24) to (25,17) the car rides the narrow grass tops
   of a wall network across the plateau: `TrackWallStraight`(33,9,25),
   `DecoWallBasePillar`(32,9,25) and chains of `DecoPlatformToDecoWall` /
   `PlatformGrassToDecoWall` edge pieces (z22-23 @ x30-34 → z21 @ x25-28 →
   z19 @ x25-30 → z17-18 @ x25), weaving NW. The ridge is flanked by a
   `WaterGrassRampRoad*` water channel at x24 (z23-26), `DecoCliff10*` faces
   (z27 and z18), and grass drop-offs — falling off costs the run.
   Exit: `TrackWallToRoadDirt`(25,9,17)d1 (road clip west) ramps down into
   **CP2** `RoadDirtCheckpoint`(24,9,17)d1 travel W.
5. **Banked hook S + rally roller (y9-10):**
   `RoadDirtTiltTransition2UpRightCurveIn`(22,9,17)d3 (2×2, x22-23/z17-18)
   banks the W-travel into S-travel; `RoadDirtTiltTransition2DownLeft`
   (22,9,19)d0 un-banks heading S; `RallyRoadDirtLowToRoadDirtUpStraightX2`
   (22,9,21)d2 (z21-22) drops road→rally-low; then an embankment S-curve of two
   `RallyRoadDirtHighToLowDownCurve2Right` pieces — (21,9,23)d2 (x21-22/z23-24)
   S→W and (19,9,24)d0 (x19-20/z24-25) W→S — the car sweeps across the
   High/Low faces of the embankment like a mini-roller;
   `RallyRoadDirtLowToRoadDirtUpStraightX1`(19,9,26)d0 climbs back to road
   level; `RoadDirtCurve2`(19,10,27)d2 (x19-20/z27-28) turns S→E.
6. **T-branch + CP3:** `RoadDirtBranchTShaped`(21,10,28)d0 — a 3-way junction:
   W arm = main line from the Curve2, S arm = onward to CP3, N arm =
   `RoadDirtSlopeBase`(21,9,27)d0, a grass re-entry ramp from the low meadow
   (recovery/cut line). **CP3** `RoadDirtCheckpoint`(21,10,29)d0 travel S.
7. **Elevated banked U-turn (y10→12):** `RoadDirtSlopeStart2x1`(21,10,30)d0
   climbs to y11; `RoadDirtTiltCurve2DownRight`(21,11,32)d2 (2×2, x21-22/z32-33)
   banked S→E; `RoadDirtTiltStraight`(23,12,33)d3 — a FULLY banked straight,
   elevated on a `TrackWallStraightPillar` stack (y9-11); 
   `RoadDirtTiltTransition2UpLeftCurveIn`(24,12,32)d2 (x24-25/z32-33) banked
   E→N. Both 2×2 banked curves stand on matching `TrackWallCurve2Pillar` +
   `TrackWallCurve2` support stacks (profile-matched pillars, as in S04-06).
8. **Rally-high descent through the item CP (y12→10):**
   `RallyRoadDirtHighToRoadDirtDownStraightX2`(25,12,30)d0 (z30-31) converts
   road→rally-high; `RallyRoadDirtHighStraight`(25,12,29) carries **CP4**, the
   16m item gate at block y12, yaw 180° (crossed heading N);
   `RallyRoadDirtHighSlopeBase`(25,11,28) + (25,10,27) step the embankment road
   down 1 Y per cell; `RallyRoadDirtHighToLowDownStraightX2`(25,9,25)d2
   (z25-26) drops High→Low; `RallyRoadDirtLowToRoadDirtUpStraightX2`(25,9,23)d2
   (z23-24) climbs Low→road y10; `RoadDirtPenaltyDirt`(25,10,22)d0 — a straight
   with rough penalty-dirt surface (slows you if you stray off the packed line).
9. **Banked-wave finish (z=20, y10):** `RoadDirtTiltTransition2UpLeftCurveIn`
   (25,10,20)d0 (x25-26/z20-21) banks N-travel into E-travel; **CP5**
   `RoadDirtCheckpointTiltLeft`(27,10,20)d3 sits ON the bank;
   `RoadDirtTiltTransition1DownRight`(28,10,20)d3 un-banks UP to a flat crest —
   the flat clip of a tilt piece is at anchor+1, so plain
   `RoadDirtStraight`(29,11,20)d3 legitimately sits at y11;
   `RoadDirtTiltTransition2DownRight`(30,10,20)d1 (x30-31) rolls back down into
   the opposite bank; `RoadDirtTiltTransition1UpLeft`(32,10,20)d3 flattens at
   y10 → **Finish** `RoadDirtFinish`(33,10,20)d3 travel E. The whole finish
   straight is a bank-up / crest / bank-down "wave" crossing the plateau on a
   row of `TrackWallStraightPillar` supports (x27-32, y9).

## Block families histogram (total 677)
Deco* 479 (DecoWallBasePillar 290 — terraces/canyon walls; DecoPlatform* 147 —
the plateau + its ToDecoWall edges; DecoCliff10* 25; DecoWallBase etc. ~17) ·
Water* 52 (WaterGrass channel/moat) · Structure* 44 (pillars, supports, screen
frames) · TrackWall* 33 (route supports + ridge + 2 TrackWallToRoadDirt ramps) ·
RoadDirt (pure) 23 · RallyRoadDirt 17 · Canopy* 10 · PlatformDirt 5 · Stand 4
(`Stand*OnDecoWall` spectators on wall tops) · RoadTech 1 (converter) ·
Technics/Stage ~9 (StageTechnicsLightStraight, TechnicsScreen2x3/4x1).

## Gameplay items
None (no boost/reactor/turbo items, 0 `Special` blocks). One waypoint item:
`GateCheckpointLeft16m` on the rally-high lane (see CP4). Gameplay difficulty
comes from narrow ridge riding + penalty-dirt strips instead of speed items.

## Scenery patterns
- 789+ items match `Spring*` — `Spring` grass tufts everywhere (many at game-Y
  83-105 = block y10-13, carpeting cliff/terrace tops) + `SpringTree{VerySmall,
  Small,Medium,Big,Tall}` clusters; 1 `Podium` item at block (23,11,31) beside
  the elevated banked U-turn.
- Plateau construction: `DecoPlatformBase` fill + `DecoPlatformToDecoWall` /
  `PlatformGrassToDecoWall` narrowing edges + `DecoPlatformSlopeBase*` skirts;
  `DecoCliff10*` faces close the sides; `DecoWallBasePillar` (290!) builds the
  outer terraces.
- Grandstands mounted directly on walls: `StandStraightOnDecoWall` /
  `StandCornerOutOnDecoWall` overlooking the ridge section.
- `TechnicsScreen*` + `StageTechnicsLightStraight` dress the finish plaza;
  `StructureSupportDeadend`/`StructurePillar` frame it.

## Lessons for building
- **RallyRoadDirt family = two lanes per block**: `...Low*` pieces run at the
  embankment base, `...High*` on its crest; `LowToRoadDirtUpStraightX1/X2` and
  `HighToRoadDirtDownStraightX2` convert to normal dirt road at either level;
  `HighToLowUp/DownCurve2Right` 2×2×2 corners move between lanes while turning.
  A rally section gives elevation play (±1-2 Y) with no separate slope blocks.
- **Wall-ridge riding idiom**: `TrackWallToRoadDirt` (1×1, one road clip) ramps
  a dirt road onto wall tops; ride `TrackWallStraight` / `DecoWallBasePillar` /
  `DecoPlatformToDecoWall` ridge lines, then exit through a mirrored converter.
  Flank the ridge with water/cliff drops for stakes.
- **Tilt pieces are 2 Y-cells tall; "Down" ends clip flat road at anchor+1** —
  so a flat straight at y11 between tilt transitions anchored y10 is correct,
  producing a banked "wave" (bank up → 1-cell flat crest → bank down).
- **Banked checkpoint + banked wave as a finish straight** — CP on the bank,
  finish on the flat, all in one row over pillar supports.
- **`RoadDirtBranchTShaped` + `RoadDirtSlopeBase` spur** = official recovery /
  alternate re-entry ramp joining the main line at a T.
- **`RoadDirtPenaltyDirt`** = straight with a rough strip; use to punish wide
  lines without walls.
- Elevated starts can sit on `TrackWallDeadendRoundPillar` columns (round
  dead-end wall caps stacked 3 high).
