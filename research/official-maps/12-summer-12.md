# Summer 2025 - 12  (blocks: 1258 = 981 grid + 277 FREE, items: 1725, map 48×40×48)

## Theme / one-line description
Anniversary mountain climb built with FREE BLOCK MODE: the entire racing line
(277 blocks) is free-placed (off-grid, rotated to hug a DecoWall mesa
landscape that peaks at grid y25+). Track: platform Slope2 climbs with banked
checkpoints, diagonal wall sections, a full loop, boost pads, a reset-gate
wall, and a 4-gate finish wall — everything standing on ~95 free
StructureBase supports.

## CRITICAL tooling finding (calibration)
- EVERY block waypoint (start, 5 CPs, 4 finish gates) is a free block:
  find_waypoints returns them ALL at (-1,0,-1), dir=0 — not a single phantom
  this time but systematic.
- `get_blocks_in_area(0,0,0,...)` (981) EXCLUDES free blocks. Querying a box
  that includes cell (-1,0,-1) returns them (names + counts only, no usable
  coords/dirs). 1258 total. **Cell-level route tracing is impossible via this
  API on free-block maps** — only item waypoints carry real positions.

## Waypoints
Block gates (free, positions unknown): `PlatformTechStart`,
`RoadTechCheckpoint` ×2, `PlatformTechCheckpointSlope2Left` (banked-traverse
CP), `PlatformTechWallCheckpointLeft` (CP ON a wallride wall), `GateCheckpoint`,
`GateFinish` ×4 (finish wall of four gates side by side).
Item CP gates (real positions, block_y = grid_y+8):
| pos (grid) | items | pitch/roll | note |
|---|---|---|---|
| (13,11,34) | GateCheckpointCenter32mv2 | roll −0.262 | lowest gate, 15° banked |
| (19,14,24) | GateCheckpointCenter16mv2 | pitch 0.486, roll −0.356 | on a steep compound slope |
| (8–9,18–19,19) | Left32m+Center8mv2+Right32m | pitch −0.286, roll 0.313 | STEPPED wide barrier: 3 gates, each ~6 game units higher, following a banked hillside diagonally (y_game 145→151→158) |
| (16,21,24)+(16,22,23) | Left32m+Right32m | pitch 0.251, roll −0.383 | high pair, compound tilt |
| (21–22,25–26,28) | Left32m+Right32m | pitch 0.083, roll −0.245 | summit pair, y_game 204–211 (block y≈33) |
Elevation profile of gates suggests a low start (~y11 near z34 south),
climbing NW then NE to a ~y26 summit before the finish-wall.

## Route kit (free-block name census, 277 blocks)
- Climb sections: PlatformTechSlope2Straight ~30, Slope2Start ~9, Slope2End 2,
  Slope2Curve2In 3, Slope2Curve3In 5, Slope2Curve1Out 1 — long free-form
  Slope2 ribbons with curves IN the slope.
- Diagonal kit: PlatformTechDiag1 ×2, Diag1Slope2UpLeft/UpRight/DownLeft/
  DownRight ~13, Diag1Wall4UpRight ×3 / Wall4DownLeft ×3 — diagonal slope and
  diagonal WALL transition pieces (wall sections entered diagonally).
- Wallride: PlatformTechWallStraight4 ~13, WallStraight ×5, WallCurve2x4 ×2,
  `PlatformTechWallCheckpointLeft` (checkpoint embedded in the wall),
  PlatformTechSlope2LoopStart ×3, DecoWallLoopOutStart ×1.
- FULL LOOP: PlatformTechLoopStart ×10 + PlatformTechLoopEnd ×12 — a wide
  loop-the-loop (multi-lane, like a 4–5 block wide loop) mid-route.
- RoadTech interludes: Curve1 ×3, Curve3 ×2 (sweepers), ChicaneX3Right,
  SlopeStart2x1, RampLow (jump), RoadTechCheckpoint ×2, PlatformTechToRoadTech
  ×2 converters, TiltTransition2DownLeft/UpLeft (banked entry/exit).
- Speed & effects: `RoadTechSpecialBoost2`, `PlatformTechSpecialBoost` ×2,
  `RoadTechSpecialTurbo`, `GateSpecialReset` + `GateExpandableSpecialReset` ×6
  (a reset WALL — kills stored boost after the fast section, cf. S04).
- Show scenery (free): StructureBase ×~95 (truss lattice holding the flying
  track), StructurePillar ×8, StructureStraight/Deadend/SupportCurve1In,
  StageStraight ×4 + StageDoubleCurve2 (concert-stage arches),
  TechnicsScreen2x1/4x1/4x1X2 ×6 (video screens).

## Block families histogram (981 grid blocks)
- DecoWall* 498 + other Deco 59 (mesa terraces the free track drapes over)
- Platform* 85 (plain `PlatformBase` decks in the grid, e.g. (12,15,32))
- remainder: Stand/Structure/Technics grid scenery. No Water. No grid roads
  at all — the grid is pure landscape.

## Gameplay items / speed elements
No boost/reactor ITEMS; all effects are free BLOCKS: 3 boost pads + 1 turbo on
the climb, and a 6-piece GateExpandableSpecialReset wall + GateSpecialReset.

## Scenery patterns
Items 1725: 526 SummerPalmTree (planted in rings on mesa tops, y_game 122/146
plateaus), 202 Flag8m (flag lines along track edges), 35 TM5TH glitter,
rest unfiltered (~950) small props. Palm-ringed mesas + truss-and-stage
"festival" framing around the flying free-form track.

## Lessons for building
- Free block mode lets official maps drape Slope2/wall/loop ribbons over
  terrain at arbitrary rotation — but our MCP API cannot read free-block
  positions; expect (-1,0,-1) waypoints and do item-based analysis.
- Checkpoints exist for every context: on a banked slope
  (`PlatformTechCheckpointSlope2Left`), ON a wallride wall
  (`PlatformTechWallCheckpointLeft`), plain gate (`GateCheckpoint` block).
- A wide CP across a banked hillside = stepped item-gate row (Left32+Center8+
  Right32), each gate offset in Y to follow the bank, sharing pitch/roll.
- Item gates on free-form terrain combine BOTH pitch and roll to lie flush on
  compound slopes (all 5 item CP groups here are tilted in 2 axes).
- Finish can be a WALL of four `GateFinish` blocks side by side.
- Diag1Wall4 pieces let a wallride be entered/exited diagonally;
  Diag1Slope2 pieces do the same for climbs.
- Boost blocks before a reset-gate wall (GateExpandableSpecialReset xN) =
  bounded speed section (S04 pattern re-used at campaign map 12).
