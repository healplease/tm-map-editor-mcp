# Summer 2025 - 13  (blocks: 2050, items: 1262, map 48×40×48)

## Theme / one-line description
Tropical-island OFF-ROAD map: no Road* blocks at all — the whole route runs over
sculpted Deco terrain (grass knoll tops, dirt slope faces, cliff canyon, water
pond), start is the only gameplay block; every waypoint is an item gate and
almost every waypoint is paired with a 32m boost gate ("full-throttle CP chain").

## Waypoints (route order; travel dir derived from geometry + boost placement)
1. Start  BLOCK `PlatformGrassStart` (15,17,23) dir=0 → travel South (+Z)
2. CP1  item `GateCheckpointCenter32mv2` (16,~17,27) yaw π/2 — crossed EAST
3. CP2  item 32mv2 (21,15,25) yaw π/4 — diagonal, crossed NE→SE area (descent)
4. CP3  item pair 32mv2 (22,13,29)+(22,13,30) yaw π/2 — 2-wide wall, crossed WEST
5. CP4  item pair 32mv2 (23,12,26)+(24,12,26) yaw π — crossed NORTH (into pond bowl)
6. CP5  item triple 32mv2 (25,13,20)(26,13,20)(27,13,20) yaw π — 96m wall MID-POND, crossed NORTH
7. CP6  items 32m+8m+32m (30,12,19)(31,12,18)(31,12,18) yaw π/4 — stepped diagonal wall in the canyon, crossed ~SE
8. CP7  item pair `GateCheckpointCenter24m` (31,15,23)+(32,15,23) yaw 0 — crossed SOUTH at top of the 4-lane climb
9. CP8  item 32mv2 (38,16,26) yaw 0 — crossed SOUTH on upper terrace
10. Finish item `GateFinishCenter16mv2` (37,16,31) yaw −π/2 — crossed WEST
(Item Y rule block_y = grid_y+8 re-confirmed on all 10; no phantom waypoints.)

## Route trace (section level — terrain driving, no road-block chain exists)
1. **Start plateau (y17)**: `PlatformGrassStart` (15,17,23) heading S over
   `DecoWallBaseGrass` tops (x14–16, z22–28, y16–17); a `GateSpecial32mBoost`
   (15,~18,24) fires immediately after launch.
2. **Eastward terrace descent (y17→y14)**: swing left through CP1 (16,27)
   heading E; grass-top terraces step down one Y per cell eastward:
   BaseGrass y16 (x15–16) → y15 (x16–17,z23–24) → y14 (x18–21,z24–26), with
   `DecoPlatformSlopeBase`/`Slope2Base` faces (x17–20, y15–16, z23–29) as the
   ramps between terraces. CP2 (21,25) crossed diagonally mid-descent.
3. **Hairpin at y13→y12**: continue E then turn back WEST through the 2-wide
   CP3 wall (22,13,29–30); drop onto the horseshoe rim
   `DecoPlatformSlopeBase(Curve1Out*)` (x20–22, y12, z29–31) — a 180° left
   U-turn (W→S→E) around the rim.
4. **Bowl drop to the pond (y12→y11)**: head NORTH through CP4 (23–24,12,26)
   down the funnel of `DecoPlatformSlopeBaseCurve1In*` (x23–26, y11, z25–26).
5. **Water crossing**: pond built from `WaterDirtRampRoadStraight` banks —
   south bank row z21 (x21–27, dir2), north rows z19–20 (x24–28), corner
   `WaterDirtRampRoadCurveIn` at (23,19/20) and (29,19/20), over `WaterBaseDirt`
   (84 cells, y12). Car splashes straight NORTH across the water; the 96m CP5
   wall (x25–27, z20) sits mid-pond with three 32m boosts directly under it.
6. **Cliff canyon East (y11–12)**: exit north bank into a gully walled by
   `DecoCliffDirtTop*` pieces (x29–36, z16–21, y11–13); run EAST along the
   canyon floor crossing the stepped diagonal CP6 (30–31, z18–19).
7. **4-lane wide climb SOUTH (y12→y15)**: hard right onto
   `DecoPlatformDirtSlope2Start2` row (x30–33, y12, z20) → `...Slope2End` row
   (x29–35, y14, z22): a 2-step, 4-lane dirt wall-climb; twin 24m boosts at
   (32,14,22) at the crest, then CP7 (31–32, z23) crossed southbound.
8. **Traverse to the upper terrace (y14→y15)**: `DecoPlatformDirtSlopeBase`
   cells (x33–35, y14, z24–26) rise E to the terrace ring (x36–39, y15,
   z25–31, tops y16).
9. **Terrace loop + finish**: east along z25, boost (38,15,25), CP8 (38,26)
   southbound, follow the ring x38–39 south to z31, turn right (west) along
   the z31 row and cross the 16m finish (37,16,31) heading WEST.

## Block families histogram
- DecoWall* 1437 (980 `DecoWallBasePillar` fill/support, 178 `DecoWallBaseGrass`
  drivable grass tops, 31 `DecoWallSlope*Grass`, rest edge pieces)
- DecoPlatform* 246 (57 `DecoPlatformSlope*` incl. Dirt variants — the ramps)
- Structure* 131 (`StructureSupport*` scaffolding under stands/screens)
- Water* 106 (22 `WaterDirtRampRoad*` pond banks + 84 `WaterBaseDirt`)
- DecoCliff* 74 (`DecoCliffDirtTop*` canyon walls, `DecoCliffTop*` west knoll)
- Stage* 24, Stand* 24, Technics* 7 (spectator dressing near start)
- `PlatformGrassStart` 1 — the ONLY gameplay block on the map

## Gameplay items
16 boost gates (13×`GateSpecial32mBoost`, 2×24m, 1×8m). Signature gimmick:
**almost every CP has boost gate(s) stacked at/adjacent to it** — same x/z as
the CP items, ~7 game units lower (at car height), matching the CP's yaw
(including the π/4 diagonals). Descent CPs put the boost on the exit side
(CP1/CP3/CP4/CP5); climb CPs put it just BEFORE the gate at the crest
(CP7, CP8). Plus one lone boost right after the start block.

## Scenery patterns
- 1084 tree items, mostly `SummerPalmTree`/`PalmTreeDirt*` (777 match "Summer")
  — palms carpet every terrace and ring the pond; no Spring/Flag/TM5TH items.
- Terrain itself is the scenery: stacked `DecoWallBasePillar` columns (980)
  carry the grass-top mesa; `DecoCliffDirtTop*` make the canyon walls.
- Stadium dressing (Stage/Stand/TechnicsScreen) clustered around the start
  plateau only.

## Lessons for building
- A full campaign map can be built with ONE gameplay block (start) + item
  gates: terrain-only routes are viable; census showed 0 Road*, 0 Special*.
- Boost-coupled checkpoints: place `GateSpecial*Boost` items at the same x/z
  and yaw as a CP gate, ~7 units below the CP item origin — the car takes
  CP + boost in one crossing. Scale boost width to the CP wall (32m each).
- Wide CP walls by butting 32mv2 gates (2- and 3-wide here) work off-road too;
  diagonal barriers use the stepped 32+8+32 trick from S12 but FLAT (pitch 0).
- Water pond crossing: `WaterDirtRampRoadStraight` rows facing each other
  (dir2 south bank / dir0+dir2 north rows) + `WaterDirtRampRoadCurveIn`
  corners around `WaterBaseDirt` = drive-through splash section; put a CP+boost
  wall mid-water.
- Multi-lane terrain climb: a row of 4 `DecoPlatformDirtSlope2Start2` (steep,
  2-long) into a row of `Slope2End` = 2-Y-step wall climb with 4 parallel lanes.
- `DecoCliffDirtTop*` corner/straight pieces enclose a drivable canyon gully;
  cliff tops at y12–13 wall a y11 floor.
- Terrain terraces: `DecoWallBaseGrass` tops stepping 1 Y per cell with
  `DecoPlatformSlopeBase` faces between levels read as a natural hillside but
  drive like a wide staircase ramp.
