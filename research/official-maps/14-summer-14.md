# Summer 2025 - 14  (blocks: 5697 grid + 227 free = 5924, items: 2916, map 48×40×48)

## Theme / one-line description
"Water park" map on the RoadBump surface: the car spirals up through terraced
water pools and banked bump U-turns, laps a double-decker U-turn complex, then
crosses a large elevated lake (`PlatformWater` at y18) through a 160m checkpoint
wall and a 4×3 `GateExpandableSpecialBoost2` wall to an island finish. Heavy use
of free-placed effect gates (Boost/NoEngine/Reset).

## Waypoints (route order)
1. Start  BLOCK `RoadBumpStart` (37,12,27) dir=1 → travel WEST
2. CP1  item `GateCheckpointRight16m` (34,12,28) yaw 0 — crossed SOUTH in the splash pool
3. CP2  item `GateCheckpointLeft32m` (37,12,31) yaw 0 — crossed SOUTH at the x37 column
4. CP3  BLOCK `RoadTechCheckpoint` (22,18,28) dir=0 → travel SOUTH (lower deck)
5. CP4  BLOCK `RoadBumpCheckpoint` (15,18,31) dir=2 → travel NORTH (return leg)
6. CP5  item wall ×5: Left32m+3×Center32mv2+Right32m at x14, z15–19, y18 (yaw π/2)
   — 160m-wide shoreline wall crossed EAST entering the lake
7. CP6  item `GateCheckpointRight32m` (28,18,10) yaw π/2 — crossed EAST on the
   lake's north margin; `GateSpecial32mBoost2` item at x27 immediately before it
8. (free BLOCK `PlatformWaterCheckpoint` reported at (-1,0,-1) — a free-placed
   water CP somewhere on the lake, coords unavailable)
9. Finish BLOCK `PlatformTechFinish` (29,18,23) dir=0 → travel SOUTH (lake island)

## Route trace
1. **Start & splash (y12)**: `RoadBumpStart` (37,12,27) west into converter
   `RoadTechToRoadBump` (36,12,27) d3, off the road end into a shallow pool of
   `PlatformWaterRampBase` (x34–35, z27–30, y12). Left turn in the water through
   CP1 (34,28) heading south.
2. **No-brake corner**: left again eastbound along z30–31 over
   `PlatformTechSpecialNoBrake` (36,12,31) d3, then hard right south at x37:
   `PlatformTechToRoadTech` (37,12,31) + CP2 item + `RoadTechToRoadBumpX2`
   (37,12,32–33) — brakes are dead through the 90° entry.
3. **Banked bump U-turn #1 (y12)**: `RoadBumpTiltTransition2UpLeftCurveIn`
   (36,12,34) d2 → `RoadBumpNarrowTiltLeft` (35,12,35) d3 →
   `RoadBumpTiltTransition2DownRightCurveIn` (33,12,34) d2: S→W→N banked
   hairpin at the map's south edge.
4. **Wet climb (y12→14)**: north up the y13 water strip (`PlatformWaterRampBase`
   x32, z30–33) into `RoadTechToRoadBumpSlopeUpX2` (32,13,28) d2 — a slope
   that climbs WHILE converting theme.
5. **Terrain switchback east (y14)**: right over DecoPlatform terrain back to
   x37, then south: `RoadTechToRoadBump` (37,14,32) + `RoadBumpStraight`
   (37,14,33) d0.
6. **Banked bump U-turn #2 (y14)**: identical Tilt trio one level up
   (36,14,34)/(35,14,35)/(33,14,34) — the same hairpin geometry is stacked
   2 Y-steps above pass #1.
7. **Climb to the bump traverse (y15–16)**: `RoadBumpSlopeBase2x1` (33,15,32)
   d2 (1×2×2 base ramp, faces N/S) → banked `RoadBumpTiltCurve2DownRight`
   (31,15,26) d0 → `RoadBumpChicaneX3TiltRight` (28,16,25) d1 (2-wide, 3-long
   tilted chicane, world faces E/W) heading WEST.
8. **Upper deck (y20)**: climbs Deco terrain (x23–27) onto the y20 deck:
   `RoadBumpSlopeBase2x1` (22,20,29) on-ramp → `RoadBumpStraight` (22,20,31)
   southbound → stacked U-turn: `RoadBumpCurve4` (19,20,32) d1 +
   `RoadBumpCurve4` (15,20,32) d2 (two 4×4 curves butted = 180°) → north at
   x15 → `RoadTechToRoadBump` (15,20,31) d0 exits onto the west shore terrain.
9. **Shore loop (y20→y18)**: around the west shore over `DecoPlatformBase`/
   `DecoPlatformToDecoWall` ridge (x12–16, z17–27) descending to y18, back
   east to x22.
10. **Lower deck (y18) — same corner again**: `TrackWallToRoadTech` (22,18,27)
    d0 → CP3 block (22,18,28) southbound → `RoadTechToRoadBumpX2` (22,18,29–30)
    → `RoadBumpSpecialNoBrake` (22,18,31) right before the corner → stacked
    Curve4 U-turn at y18 (19,18,32)+(15,18,32) → CP4 block (15,18,31)
    NORTHBOUND → `RoadBumpChicaneX3Left` (14,18,28) d2 (x14–15, z28–30).
11. **Lake entry**: north on the shore, right turn east through the 160m CP5
    wall (x14, z15–19, y18) into the elevated lake (`PlatformWaterBase` 55 +
    shallow cells, y18, roughly x14–35, z8–20).
12. **Boost lake crossing**: east along the north margin, `GateSpecial32mBoost2`
    item (x27, z10) then CP6 (28,18,10); right turn SOUTH through the grid
    4-wide × 3-high `GateExpandableSpecialBoost2` wall (x31–34, y17–19, z13,
    d0, travel=(0+2)=South ✓ rule holds); full-speed water run south past the
    free `PlatformWaterCheckpoint` to the island Finish (29,18,23).

## Block families histogram
- Deco* 4637 grid + 174 free (cliffs to y28, DecoPlatform shores/terraces,
  DecoWall ridges) — dominant terrain
- Water* 904 grid + 15 free: 762 `PlatformWaterRampBase` (drivable shallow
  pools at y10 west lagoon, y12/y13 east pools, y18 lake), 55 `PlatformWaterBase`,
  rest edges; 1 free `PlatformWaterCheckpoint`
- Road* 29 total: RoadBump 26 (tilt hairpins, Curve4s, chicanes, CP, start),
  RoadTech 9 incl. converters (`RoadTechToRoadBump(X2)`,
  `RoadTechToRoadBumpSlopeUpX2`, `PlatformTechToRoadTech`, `TrackWallToRoadTech`)
- Gate* 12 grid (`GateExpandableSpecialBoost2` 4×3 wall) + 34 FREE effect gates:
  12 Boost2, 6 Boost, 8 NoEngine, 10 Reset (free-placed, coords unavailable)
- Structure* 78, PlatformTech 6 (incl. finish, NoBrake pads)

## Gameplay items / effects
- BLOCK effect gates dominate: the 4×3 Boost2 wall on-route plus 34 free-placed
  `GateExpandableSpecial{Boost,Boost2,NoEngine,Reset}` panels — a
  boost → no-engine glide → reset chain somewhere on/over the water (free
  placement hides coords; pattern extends S04's reset-wall idiom).
- 2 `Special*NoBrake` surface blocks placed just before 90° corners
  (PlatformTech version at water level, RoadBump version on the deck).
- Single boost ITEM (`GateSpecial32mBoost2`) feeding CP6 on the lake.

## Scenery patterns
- 1775 `Spring*` items (957 `SpringPalmTree`) around pools and shores;
  727 custom `TM5TH\...` items (Balloon2 clusters floating above the lake,
  AnniversaryText structures); `RoadSign*` boards mark corners (RoadSignC at
  the first pool turn).
- Tall `DecoCliffTop*` island mass rises to y28 north-centre; the lake sits in
  its skirt at y18.

## Lessons for building
- Shallow water is drivable: pave pools with `PlatformWaterRampBase` at any Y;
  cars splash through with speed loss — official maps chain pools at rising
  levels (y12 → y13 → y18) as a "water staircase".
- Roads can END into water: a road piece one Y above a pool with no connector
  is an intentional splash transition (start straight → y12 pool here).
- Stacked hairpins: the identical banked-tilt U-turn trio
  (`TiltTransition2UpLeftCurveIn` + `NarrowTilt` + `TiltTransition2DownRightCurveIn`)
  placed twice at y12 and y14, and a Curve4+Curve4 180° placed twice at
  y18/y20, reuse the same x/z footprint for a compact spiral ("driven twice,
  two levels" corner blocks).
- Two `RoadBumpCurve4` (4×4) butted (d1 at x19 + d2 at x15, same z) = a clean
  8-cell-wide 180° U-turn.
- `RoadTechToRoadBumpSlopeUpX2` shows converters exist as SLOPE variants —
  surface change and climb in one 2-cell piece.
- `Special*NoBrake` pads immediately before tight corners force commitment —
  placed on the entry cell, not the corner itself.
- Free-placed `GateExpandableSpecial*` panels (Boost/NoEngine/Reset) are used
  like items for angled effect walls; census with x_min=-2 or they're invisible
  (they all report (-1,0,-1)).
- A 160m checkpoint wall = Left32m + N×Center32mv2 + Right32m items butted in a
  line at the shoreline, so the whole lake entry is one CP.
