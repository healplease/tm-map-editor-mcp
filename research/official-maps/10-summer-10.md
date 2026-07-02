# Summer 2025 - 10  (blocks: 3683, items: 4145, map 48×40×48)

## Theme / one-line description
TM 5th-anniversary "plaza" map: a walled terrace arena built almost entirely from
Platform blocks (Tech/Dirt/Grass), with a wallride bowl, a banked hillside
traverse, two wallride U-turns and a VERTICAL wall-launch finish through
horizontal finish gates. No RoadTech driving to speak of (only the start ramp).

## Waypoints (route order)
| # | kind | name | pos (grid) | dir/yaw | note |
|---|------|------|-----------|---------|------|
| S | block | PlatformTechStart | (7,14,12) | d0 → travel S | on a y14 pedestal |
| 1 | item×2 | GateCheckpointLeft32m + Right32m | (10,11,20)+(9,11,21), y_game=26 | yaw 0.785 (45°) | DIAGONAL CP pair across the landing zone |
| 2 | block | PlatformTechCheckpointSlope2Left | (17,12,32) | d3 → travel E | CP embedded in a banked slope traverse |
| 3 | item×4 | GateCheckpoint Left/Center v2 ×2/Right 32m | x25–28, y11, z13 | yaw≈0, travel N | 128m-wide CP barrier before the wallride bowl wall |
| 4 | item×2 | GateCheckpointLeft/Right32m | (35,11,23)+(36,11,23) | yaw ±π, travel N | on grass return deck |
| F | item×2 | GateFinish32m ×2 | (35,17,14)+(36,17,14), y_game=74 | pitch ±1.5708 (HORIZONTAL) | car launches vertically up a wall through them |

Item-Y rule re-confirmed: CP items y_game=26 → grid_y 3 → block y 3+8=11 (stand on y11 decks).
No phantom waypoint on this map.

## Route trace
1. **Start drop (S→CP1), heading South.** `PlatformTechStart` (7,14,12) d0 on a
   y14 pedestal → `PlatformTechToRoadTech` (7,14,13) d0 (converter) →
   `RoadTechSlopeEnd2x1` (7,13,14) d2 → `RoadTechSpecialTurboSlopeDown`
   (7,12,16) d0 (**turbo ON the downhill**) → `RoadTechSlopeStart2x1` (7,11,17)
   d2 → `PlatformTechToRoadTech` (7,11,19) d2 back to platform at ground-deck
   y11. Lands in an `OpenTechZoneEnd*` apron (x7–12, z19–23);
   `PlatformTechBaseWithHole24m` (6,11,19) is a hole-trap west of the line.
2. **Diagonal CP1.** The 45°-yaw item pair (9–10, 11, 20–21) is crossed
   heading south-east out of the zone.
3. **Southbound platform lane (x11–13, z21–30, y11).** `PlatformTechBase`
   chain (11,21)(11,22)(12,23) → `PlatformTechSpecialTurbo` (12,11,24) d0 →
   bases (12, z25–30)(13,30). An `OpenTechRoad` straight crosses this column at
   z27 (see scenery: decorative crossing lane).
4. **Banked hillside traverse EAST (CP2).** At z31–32 a 10-wide artificial
   hillside: `PlatformTechSlope2Start` row (x13–15 + x19–23, y11, z31) d0 +
   `PlatformTechSlope2Straight` row (x15–22, y12, z32) + OpenTechZone
   slope-edge fillers (x16/x18). The car rides up at the west end and drives
   ACROSS the slope face heading EAST, banked ~26.6°:
   `PlatformTechCheckpointSlope2Left` (17,12,32) d3 is 1×3×1 with spawn
   roll = −26.565° (get_block_info) — proof the CP is crossed sideways-banked;
   d3 → travel = (3+2)%4 = East. Exits down at x23 (Slope2Start (23,11,31)).
5. **Turbo row + northbound deck.** 4-wide `PlatformTechSpecialTurbo` row
   (x21–24, y11, z30) d2 → travel North (gate rule holds for turbo blocks).
   Car runs the wide `PlatformTechBase` deck x22–24 from z30 down to z16, with
   a `PlatformTechSlopeBase` embankment column at x25 (z20–28) d3 catching the
   east edge. A Canopy ring (x21–23, z22–26, y14) roofs this deck (scenery).
6. **Wallride bowl (CP3).** At the north end the dirt kit takes over:
   `PlatformDirtBase` field x25–30, z13–14; north wall `PlatformDirtLoopStart`
   (x23–28, y11, z12) d2 with `PlatformDirtLoopEnd` (x24–26, y15, z12) above;
   west wall `PlatformDirtLoopStart` (x21, y11, z15–18) d1 with LoopEnd above,
   and `PlatformDirtLoopEndCurve3In` (21,15,12) d1 joining the two walls at the
   NW top corner — a quarter-pipe BOWL. The 128m CP3 gate row (x25–28, z13)
   is crossed heading north into the wall; the car rides the z12 wall, drifts
   east along it and drops back onto the dirt bases heading southeast.
7. **Exit turns.** `PlatformTechCurve3In` (28,11,15) d0 / (31,11,15) d2,
   `PlatformTechCurve1` (30,11,17) d2 + bases (30, z15–16) turn the car from
   east to SOUTH onto the wide deck x31–34 (z17–25, d2, with `PlatformTechDiag1`
   (34,11,23) corner trim).
8. **Wallride #2 with 180° U-turn.** West side of the deck is a vertical wall:
   `PlatformTechLoopStart` (x32, y11, z21–31) d1 + `PlatformTechWallStraight4`
   (x32, y15, z28–31). Car transfers onto the wall southbound; at the south end
   the WALL ITSELF TURNS: `PlatformTechWallCurve3x4` (32,15,32) d2 then
   (35,15,32) d1 — two quarter wall-curves back-to-back = 180° U-turn at
   height, dropping the car onto `PlatformGrassLoopStartCurve3In` (32,11,32) d2
   / (35,11,32) d1 and out NORTHBOUND onto the grass deck.
9. **Grass return corridor (CP4).** `PlatformGrassBase` deck x35–36, z15–31,
   flanked by opposing quarter-pipes `PlatformGrassLoopStart` x37 d3 (z23–31)
   and x38 d1 (z23–27) + `LoopStartCurve0Out` (37/38, z22) — a half-pipe
   gutter lining the corridor. CP4 item pair at (35–36, 11, 23), yaw ±π,
   travel North.
10. **Vertical wall-launch FINISH.** `PlatformGrassLoopStart` (35,11,14)+
    (36,11,14) d2 (quarter-pipe facing the northbound car) with
    `PlatformGrassWallStraight4` (35–36, y15, z14) above: the car shoots
    straight UP the wall and passes through two `GateFinish32m` items placed
    HORIZONTALLY (pitch = ±1.5708) at (35–36, grid_y 9 → block y17, z14),
    y_game = 74 ≈ 5 blocks above the deck. Finish = a vertical flight.

## Block families histogram (3683 total)
- Deco* 3158 — of which DecoWall (pillars/terraces) 2916, DecoPlatform 233
  (incl. DecoPlatformDirt terrain aprons around the arena)
- Stand* 195 (StandStraightOnDecoWall grandstand ring at y16, z35 south rim)
- Structure* 129 (StructureSupport* under canopies)
- PlatformTech 123 (main route), PlatformGrass 57, PlatformDirt ~35 true
  (140 match incl. DecoPlatformDirt)
- OpenTech 33 (zone aprons + decorative crossing road), Canopy 33 (roof islands
  over decks at y14–16), RoadTech 5 (start ramp only), TrackWall 2, Special 6

## Gameplay items / speed elements
- No boost/reactor ITEMS at all. All speed is Special BLOCKS (6):
  `RoadTechSpecialTurboSlopeDown` (7,12,16) on the start downhill;
  `PlatformTechSpecialTurbo` (12,11,24) mid-lane; 4-wide row (x21–24,11,30)
  immediately after the banked-traverse exit to power the northbound deck run.

## Scenery patterns
- Items 4145: 2361 custom `TM5TH\...` anniversary assets — `Glitter3Size2B`
  overlay confetti wrapped in 3D around route geometry (pitch/roll follow the
  surfaces), `AnniversaryText` structures; 675 `Summer*` (SummerPalmTree...);
  several hundred plain `Spring` grass tufts.
- Arena rim: stacked `DecoWallBasePillar` terraces crowned by
  `StandStraightOnDecoWall` grandstands (z35 row at y14–16) — stadium framing.
- Canopy roof islands (CanopyEndSlopeBase* rings + CanopyCenterFlatBase) float
  over the decks at y14–16; car drives under/past them.

## Lessons for building
- **Vertical finish**: LoopStart quarter-pipe + WallStraight4 + `GateFinish32m`
  items at pitch ±π/2 placed 2–5 blocks up = finish crossed while flying
  vertically. (Item pitch ±90° = horizontal gate.)
- **Banked traverse**: a row of Slope2Start (y) + Slope2Straight (y+1) makes a
  hillside you drive ACROSS; `PlatformTechCheckpointSlope2Left/Right` is the
  matching banked CP (1×3×1, spawn roll −26.57°); travel is perpendicular to
  the slope's rise, i.e. (dir+2)%4 of the CP block.
- **Wallride bowl**: two LoopStart walls at right angles + LoopEnd row above +
  `LoopEndCurve3In` top corner = quarter-pipe bowl for a lateral wallride turn.
- **Wall U-turn**: `WallCurve3x4` d(a) + d(a±1) at adjacent corners connects a
  wall run to the parallel return deck (180° turn at height); land on
  `LoopStartCurve3In` pieces.
- **Wide CP barrier**: butt 32m gate items side by side
  (Left|Center v2|Center v2|Right) for a 128m-wide checkpoint across a
  free-roam landing.
- Diagonal item CP pairs (yaw 45°) catch a corner-cutting line right after a
  drop — item gates don't need axis alignment.
- Turbo BLOCK rows (4-wide `PlatformTechSpecialTurbo`) power wide deck runs;
  the block's `direction` obeyed travel=(dir+2)%4 here.
