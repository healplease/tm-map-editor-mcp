# Summer 2025 - 06  (blocks: 1598, items: 2681, map 48×40×48)

## Theme / one-line description
Tropical lagoon Tech map (527 Water blocks, 2034 SummerPalmTree items): a compact,
tilt/banked-corner-heavy circuit that descends from a y=14 start platform through
chained banked S-curves and off-camber checkpoints down to y=10, launches a gap
jump over a zone hollow through an angled 32m item gate, and finishes on a short
banked hook over a pond. No boost/turbo of any kind.

## Waypoints (ordered)
| # | Kind | Name | Pos | dir | Travel |
|---|------|------|-----|-----|--------|
| S | block | `PlatformTechStart` | (35,14,30) | 2 | North |
| CP1 | block | `RoadTechCheckpointTiltRight` | (35,12,25) | 2 | North, right-banked |
| CP2 | block | `RoadTechCheckpointTiltLeft` | (25,12,22) | 2 | North, left-banked |
| CP3 | block | `RoadTechCheckpoint` | (22,14,17) | 1 | West |
| CP4 | block | `RoadTechCheckpoint` | (23,13,26) | 0 | South |
| CP5 | ITEM | `GateCheckpointRight32m` | game (398,18,914) → block (12,10,28) | yaw **−30°** | mid-air gate across the gap jump |
| F | block | `RoadTechFinish` | (15,13,33) | 3 | East |

All five block gates obey travel = (dir+2)%4; item CP confirms item-Y rule
(grid_y 2 → block y 10 ✓).

## Route trace
1. **Start (y14):** `PlatformTechStart`(35,14,30)d2 N → `PlatformTechToRoadTech`
   (35,14,29)d1 → `RoadTechCurve1`(34,14,29)d3 turns N→W.
2. **Banked S-descent #1 (y14→12):** `RoadTechTiltTransition2DownLeftCurveIn`
   (32,13,29)d3 (2×2, x32–33/z29–30) banks W-travel into N-travel →
   `RoadTechTiltTransition2UpRightCurveIn`(32,13,27)d3 (x32–33/z27–28) N→E →
   `RoadTechTiltTransition2DownRightCurveIn`(34,12,26)d1 (x34–35/z26–27) E→N →
   **CP1** `RoadTechCheckpointTiltRight`(35,12,25)d2 — a zig-zag of three 2×2
   banked curve-ins that drops 2 Y while reversing direction twice.
3. **Tilted S at x=34 (y12→11):** `RoadTechTiltCurve1DownLeft`(35,12,24)d0 N→W →
   `RoadTechTiltCurve1UpRight`(34,11,24)d2 + `TiltCurve1DownLeft`(34,11,23)d0
   (1-cell tilted corners stacked as an S) → heading W on z=23 at y11.
4. **Valley dip W (z=23/24, y11→10→11):** `RoadTechSlopeStart2x1`(32,10,23)d3
   descends into the dip → `RoadTechChicaneX3Left`(29,10,23)d1 (3-cell chicane,
   shifts lane z23→24) → `RoadTechSlopeStart2x1`(27,10,24)d1 climbs out (the two
   mirrored 2×1 half-slopes make a symmetric dip with the chicane at the bottom).
5. **Tilted S at x=26 + CP2:** `TiltCurve1DownLeft`(26,11,24)d2 W→N →
   `TiltCurve1UpRight`(26,11,23)d0 N→W → `TiltCurve1DownLeft`(25,12,23)d2 W→N →
   **CP2** `RoadTechCheckpointTiltLeft`(25,12,22)d2 — the whole link stays banked.
6. **North run on the bank (x=25):** `RoadTechChicaneX2TiltRight`(25,11,20)d0
   (tilted chicane!) → `RoadTechTiltCurve2UpRight`(25,11,17)d0 (2×2) rolls off the
   bank turning N→W → `RoadTechSlopeEnd2x1`(23,13,17)d1 rises to y14 →
   **CP3** `RoadTechCheckpoint`(22,14,17)d1.
7. **Triple-Curve1 slalom (y14):** `RoadTechCurve1`(21,14,17)d3 W→S →
   `RoadTechCurve1`(21,14,18)d1 S→W → `RoadTechCurve1`(20,14,18)d3 W→S →
   `RoadTechStraight`(20,14,19)d0 — three 1-cell curves = a 1-cell-offset slalom.
8. **Down + banked hook to CP4:** `RoadTechTiltTransition2DownRight`(20,13,20)d2
   (z20–21, y14→13, banking) → `RoadTechTiltTransition2UpLeftCurveIn`(20,13,22)d3
   (2×2, x20–21/z22–23) banked S→E → converter pair `PlatformTechToRoadTech`
   (22,13,23)d1 / (22,13,24)d3 → `RoadTechCurve1`(23,13,24)d0 E→S →
   `RoadTechStraight`(23,13,25)d0 → **CP4** `RoadTechCheckpoint`(23,13,26)d0.
9. **Descent to the launch (y13→10):** `RoadTechTiltTransition2DownLeft`
   (23,12,27)d2 (z27–28) → `RoadTechTiltCurve2DownRight`(22,11,29)d1 (2×2 banked
   S→W, y11) → `RoadTechSlopeStart2x1`(20,10,30)d3 descends to y10 →
   `RoadTechChicaneX2Right`(18,10,29)d3 shifts the lane one cell north and the
   road simply STOPS at x=18 — this is the launch lip (flat, y=10, full speed).
10. **GAP JUMP (5 cells):** the car flies W over an empty hollow (x=13–17), through
    **CP5 `GateCheckpointRight32m` hanging mid-air at (12.4, y10, z28.6), yaw −30°**
    (angled to sit square across the slightly drifting flight line), and lands on
    the catch zone: a **5-wide `PlatformTechSlope2Start` row (12–16,10,27)** backed
    by a scenery hill (`DecoHillSlope2*` + `StandStraight` behind it) plus flat
    `OpenTechZone*` apron pieces at (11–15,10,28–29). Wide multi-block landing +
    down-slope face = official jump-landing idiom.
11. **Finish hook over the pond:** on the apron the car bears left (S) →
    `PlatformTechToRoadTech`(11,10,29)d0 → `RoadTechSlopeStart2x1`(11,10,30)d0
    climbs y10→11 → `RoadTechTiltCurve2DownRight`(11,11,32)d2 (2×2 banked S→E) →
    `RoadTechTiltTransition2DownLeft`(13,12,33)d3 un-banks rising to y13 →
    **`RoadTechFinish`(15,13,33)d3**, travel E, skirting a `WaterGrass*` pond
    (y=9) that fills the southwest corner.

## Block families histogram (total 1598)
Deco* 930 (DecoWallBasePillar terraces + DecoHill + DecoPlatform skirts) ·
Water* 527 (WaterBase lagoon + WaterGrass pond edges — huge share!) ·
RoadTech 42 (the whole racing line) · PlatformTech 10 · OpenTech 9 (landing zone) ·
TrackWall 30 (pillar supports) · rest = Stand/Structure framing.

## Gameplay items
None — no boost/reactor/turbo items or Special blocks. Speed comes from the
elevation profile (start high, descend with banked corners).

## Scenery patterns
- Island/lagoon build: 527 Water blocks form the sea; DecoWallBasePillar terraces
  raise the land; 2034 `SummerPalmTree` items (76% of all 2681 items) carpet it.
- The jump hollow is decorated as a beach cove: OpenTechZone kerbs, WaterGrass
  pond, DecoHill behind the landing ramp, grandstands (`StandStraight`) on top.
- TrackWall*Pillar stacks again under elevated road cells (only 30 — most of the
  route hugs the terrain instead of standing on pillars).

## Lessons for building
- Banked flow-corner vocabulary: `RoadTechTiltCurve1{Up,Down}{Left,Right}` are
  1-cell banked corners chainable into tilted S-es; `TiltCurve2*` are 2×2 banked
  corners; `TiltTransition2*CurveIn` are 2×2 corners that ALSO transition between
  flat and banked (and drop 1 Y). Official maps chain 3 of them to descend while
  zig-zagging.
- Checkpoints exist in banked variants (`RoadTechCheckpointTilt{Left,Right}`) so a
  CP can sit mid-bank without flattening the road.
- Tilted chicanes exist too (`RoadTechChicaneX2TiltRight`) — lane shift while banked.
- Valley dip idiom: mirrored `SlopeStart2x1` pairs (d3 … d1) with a chicane at the
  bottom — a compression that keeps speed without a jump.
- Gap jump idiom: launch from a FLAT y-level road end (no ramp needed at speed);
  put a 32m item checkpoint gate mid-air, yawed to match the flight line (−30°
  here — item gates rotate freely, unlike blocks); land on a WIDE (5-block)
  Slope2Start row + flat zone apron, several cells of run-off before the next turn.
- `OpenTechZone*` pieces make drivable open aprons/plazas — good landing pads.
- A finish can sit mid-banked-hook right after a landing zone: landing apron →
  short climb → 2×2 banked curve → un-tilt transition → finish gate.
