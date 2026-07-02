# Summer 2025 - 15  (blocks: 1786 grid + 70 free = 1856, items: 17595, map 48×40×48)

## Theme / one-line description
MULTILAP "toy kart circuit": a compact banked RoadTech lap (x15–33, z15–34,
y10–17) laced with tilt straights, banked Curve4 sweepers, a compression-dip
valley, and a PlatformTech deck; the whole circuit is buried in ~17.6k scenery
items — glitter overlays, inflatable borders, balloons, presents (5th
Anniversary set). Only ONE speed block: `RoadTechSpecialTurbo` on the start spur.

## Waypoints
- Start   ITEM `GateStartRight16m` (20,17,31) yaw −π/2 — spawn gate on a spur,
  NOT on the lap line
- Lap line BLOCK `RoadTechMultilap` (15,16,29) dir=2 → travel NORTH (StartFinish)
- CP-A  BLOCK `RoadTechCheckpoint` (28,15,23) dir=3 → travel EAST
- CP-B  BLOCK `RoadTechCheckpoint` (27,15,15) dir=1 → travel WEST
- CP-C  BLOCK `RoadTechCheckpointTiltRight` (26,14,24) dir=3 → travel EAST (banked)
- CP-D  BLOCK `RoadTechCheckpointTiltLeft` (28,15,34) dir=1 → travel WEST (banked)
Lap CP order: A → B → C → D → lap line. No phantom waypoints.

## Route trace
**Start spur (driven once):** spawn on `RoadTechNarrowCenter` (20,17,31) d1 (a
narrow pedestal road one Y above the deck) → WEST down `RoadTechSlopeBase`
(19,16,31) → `RoadTechSpecialTurbo` (18,16,31) d1 (travel=(1+2)=West ✓) →
`RoadTechStraight` (17,16,31) → PlatformTech deck → left to the lap line.

**The lap (counter-clockwise, ~40 pieces):**
1. `RoadTechMultilap` (15,16,29) NORTH → `RoadTechTiltTransition2DownLeft`
   (15,15,27) d0 banks the road while dropping onto
2. `RoadTechTiltCurve4` (15,15,23) d3 — banked 4×4 sweeper (x15–18,z23–26)
   turning right to EAST, still banked:
3. tilted chicane train at z22–23, y15: `ChicaneX2TiltLeft` (19,15,22) d1 →
   `ChicaneX3TiltRight` (21,15,22) d1 → `TiltStraight` (24,15,23)+(25,15,23) d1
   → un-bank `TiltTransition2UpRight` (26–27,15,23) d3 → **CP-A** (28,15,23)
   flat, EAST.
4. Flat NE loop: `RoadTechCurve4` (29,15,20) d1 turns left NORTH →
   `RoadTechStraight` (32,15,19) d0 → `RoadTechCurve4` (29,15,15) d0 turns
   left WEST → `RoadTechStraight` (28,15,15) d1 → **CP-B** (27,15,15) WEST.
5. **Downhill tilt gauntlet (y14→y10)** heading west then south:
   `TiltTransition2DownRight` (25–26,14,15) d3 → `TiltStraight` (24,14,15) d1
   → `ChicaneX2TiltLeft` (22,13,15) d1 → `TiltCurve1DownLeft` (21,13,16) d3
   (turn south) → `ChicaneX2SlopeRight` (20,11,17) d2 (chicane that DESCENDS)
   → `RoadTechSlopeUBottomX2` (20,10,19) d2 — compression-dip valley bottom —
   → up via `TiltCurve1DownRight` (20,11,21) d2 + `TiltCurve1UpLeft`
   (21,11,21) d0 (turn east) → `TiltCurve2DownRight` (21,12,22) d2 →
   `TiltCurve1UpLeft` (23,13,23) d0, arriving banked on the z24 straightaway.
6. **Banked back straight (y14, z24)**: `TiltStraight` (24–25,14,24) d3 →
   **CP-C** `CheckpointTiltRight` (26,14,24) EAST → `TiltStraight` (27,14,24)
   → `RoadTechTiltSwitchLeft` (28,14,24) d3 — bank flips right→left mid-road —
   → `TiltStraight` (29,14,24) d1.
7. **Banked S-E sweepers**: `TiltCurve4` (30,14,24) d0 (x30–33, z24–27) turns
   SOUTH → `TiltStraight` (33,14,28)+(33,14,29) d2 → `TiltCurve4` (30,14,30)
   d1 (z30–33) turns WEST → `TiltCurve1UpRight` (29,14,33) d3 →
   `TiltCurve1DownLeft` (29,15,34) d1 climbing one step.
8. **Return straight (z34)**: **CP-D** `CheckpointTiltLeft` (28,15,34) WEST →
   `TiltStraight` (27,15,34) d3 → un-bank `TiltTransition2DownRight`
   (25–26,15,34) d1 → flat `RoadTechStraight` (23,16,34)+(24,16,34) d1
   (note: flat clip one Y above the tilt anchor — protocol tilt rule holds) →
   `ChicaneX2Left` (21–22,16,34) d1.
9. **PlatformTech deck home stretch**: `PlatformTechCurve3In` (18,16,33) d2 →
   `PlatformTechBase` (16–17,16,33) → `Curve3Out` (15,16,32) + `Curve2In`
   (16,16,32) S-flick → bases (15–16, z30–31) → `PlatformTechCurve1`
   (16,16,30) → lap line NORTH. Lap closes cleanly; every adjacency checked.

## Block families histogram
- Deco* 1175 (DecoWall 553 incl. BasePillar stacks, DecoPlatform 542, cliffs ~80)
- Structure* 551 (`StructurePillar` scaffolding under the elevated circuit)
- RoadTech 47 (the entire lap + spur; 20 of them Tilt* pieces)
- Platform (gameplay) 19: PlatformTech 9 deck pieces + 10
  `PlatformPlasticWallCurve3` (plastic wall quarter-turns stacked 2-high as
  corner deco/walls at the four circuit corners)
- 70 free blocks (mostly Deco set dressing), 1 `RoadTechSpecialTurbo`

## Gameplay items / effects
- `RoadTechSpecialTurbo` block on the start spur (one-time launch boost).
- No boost/reactor/no-engine items in the lap itself — a pure driving circuit.

## Scenery patterns
- 17595 items, believed record so far: 8902 custom `TM5TH\...` (7667 Glitter
  overlays wrapped around the track, 867 Balloons, 14 Presents, plus
  AnniversaryText), 4657 `Inflatable*` (Border1mStraight1m/2m/4m, TubeStraight)
  — inflatable pool-toy borders line virtually every track edge, placed with
  roll ±π/2 / pitch ±π/2 to stand as walls; 2127 `Spring*` (SpringPalmTree).
- Circuit sits on `StructurePillar` + `DecoWallBasePillar` stacks over a
  DecoPlatform base — a toy table-top diorama look.

## Lessons for building
- Multilap anatomy: `RoadTechMultilap` block is the lap line; the SPAWN is a
  separate `GateStartRight16m` ITEM on a one-way spur that merges into the
  circuit (pedestal `NarrowCenter` + `SlopeBase` drop + `SpecialTurbo` =
  launched rolling start).
- A complete banked circuit needs only ~45 RoadTech pieces: Tilt straights for
  banked runs, `TiltTransition2{Up,Down}{Left,Right}` to enter/exit bank,
  `TiltSwitchLeft/Right` to flip bank side mid-straight, `TiltCurve4` for
  banked 4×4 sweepers, `TiltCurve1/2` for tight banked corners.
- `RoadTechSlopeUBottomX2` gives a compression dip; chicanes come in Tilt AND
  Slope variants (`ChicaneX2SlopeRight` descends while zig-zagging).
- Checkpoints exist as banked variants (`RoadTechCheckpointTiltLeft/Right`) so
  CPs can live inside banked sections; all 4 gates obey travel=(dir+2)%4.
- Flat blocks meeting tilt blocks sit one Y above the tilt anchor (re-confirmed
  at z34: straights y16 vs tilt transition y15).
- PlatformTech Curve1/Curve2In/Curve3In/Out edge pieces make a drivable plaza
  corner (deck driving between road segments).
- Scenery item budget can be 10× block count: glitter overlays + inflatable
  borders + balloons; borders are placed rolled ±90° to act as low walls.
