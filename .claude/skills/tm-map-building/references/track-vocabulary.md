# Track Piece Vocabulary

Naming grammar: `<Family><Piece><Variant>`. Families are drivable SURFACE
kits; most pieces exist in every family. Full name list:
`mcp_server/knowledge/__all_blocks.txt` (~3800). Always verify exact names
with `get_available_blocks()` / `get_block_info()`.

## Surface families (all drivable)

| Family | Character |
|---|---|
| `RoadTech` | default asphalt; richest piece set |
| `RoadDirt` | drift/dirt; `RallyRoadDirt*` = embankment with TWO lanes (High crest / Low base) per block, lane-swap curves `HighToLow*Curve2*` |
| `RoadBump` | bumpy tarmac |
| `RoadIce` | slides; `RoadIceWithWall*` walled variants — put walls on corner OUTSIDES via `RoadIceToRoadIceWithWallLeft/Right`; walled diagonal kit `RoadIceWithWallDiagRight*` |
| `RoadWater` | water channel road (also used as decorative creeks) |
| `Platform{Tech,Dirt,Grass,Ice,Water,Plastic}` | full-width decks: Base, Slope2 kit, Tilt kit, wallride kit, checkpoints/finishes/starts |
| `Open{Tech,Dirt,Grass,Ice}` | open zones + `Open*Road*` center-line roads (`ToZoneLeft/Center/Right` fan a road out into a zone) |
| `SnowRoad`, `RallyCastleRoad` | themed sets (steeper banks, castle bridges) with their own converters |
| `TrackWall` | driven as narrow berm/ridge: Tilt, ChicaneX3, Hole, SlopeStart2x1, SlopeUTopX2; also the PILLAR family that supports elevated road |
| `Deco*` (DecoPlatform, DecoWall, DecoHill, DecoCliff) | terrain/scenery — but tops and slope faces are DRIVABLE; official maps route entire sections over them |
| `Water<Surface>RampRoad`, `PlatformWaterRampBase` | shallow splash water, drivable at any Y |

## Piece types (suffix grammar)

- Straights: `Straight`, `StraightX2/X4`; narrow gimmicks `NarrowSide`
  (wall one side — alternate d1/d3 to zigzag), `NarrowCenter` (center post),
  `Hole` (deck gap), `TiltHole` (banked drop-window).
- Curves: `Curve1` (1×1 tight) → `Curve5` (5×5 sweeper); `CurveIn/Out`
  variants on zones/walls. Two `Curve4` butted (d and d+1) = 180° U-turn.
- Slopes (see orientation.md for Y math): `SlopeBase`, `SlopeStart2x1/End2x1`,
  `Slope2Start/Straight/End`, steep `Slope2Start2/End2`,
  `SlopeUBottom(X2)` compression dip, `SlopeUTop(X2)` crest hump,
  corner-slopes `SlopeBaseCurve2*` (1 Y) and `Slope2BaseCurve2*` (2 Y),
  climbing chicanes `ChicaneX2/X3Slope{Left,Right}`.
- Banking: `TiltStraight`, `TiltCurve1..4`, `TiltSwitchLeft/Right` (flip bank
  side mid-straight), transitions `TiltTransition1/2Up{Left,Right}` (enter),
  `...Down{Left,Right}` (exit), combos `TiltTransition2UpRightCurveIn`
  (un-bank + turn in one piece), banked chicanes `ChicaneX2Tilt*`.
- Diagonal lanes: `DiagLeft/DiagRight` pieces step ±1 cell per cell of travel
  (`DiagRightStartStraightX2` enters the diagonal); `Diag1` half-blocks pair
  two surfaces inside ONE cell (diagonal seam); diagonal converters and
  `DiagRightCheckpoint` exist.
- Loops & wallrides (mostly Platform families):
  `LoopStart` quarter-pipe up (floor→wall), `WallStraight(2..4)` vertical wall,
  `WallCurve1..3x4` turns on the wall, `LoopEnd` (wall→ceiling),
  `LoopOutStart` overhang launcher (flings car off a wall),
  `LoopStart1x2Side` sideways crest transfer, `Slope2LoopStart` slope→pipe,
  `Diag1Wall4Up/Down` diagonal wall entry, `WallStraight4WithHole24m` window.
  Half-loop blocks: `<Road>DiagRight/LeftLoop6X` (3×6×1) and `11X` (4×11×2) —
  clips on ONE face only; two butted back-to-back = full 360° vertical loop
  (equal halves = flat; 6X+11X = loop with net −5 Y).
- Ramps/jumps: `RampLow/Med/High` (launch or catch wedge).
- Converters: `<A>To<B>` splice families — `RoadTechToRoadDirt`,
  `PlatformTechToRoadTech`, `RoadTechToRoadIce`, `TrackWallToRoadDirt`,
  `RoadTechToThemeSnowRoad`, `PlatformTechToDecoWall`… Slope variants climb
  while converting (`RoadTechToRoadBumpSlopeUpX2`); diagonal variants exist;
  two converters back-to-back = zero-length splice. The RoadTech-ish side
  clips at anchor+1 on slope converters (verify with get_block_info).

## Gates & effects

- Block gates per family: `<Family>Start`, `<Family>Checkpoint`,
  `<Family>Finish`, `RoadTechMultilap`; in-flow variants:
  `CheckpointTiltLeft/Right`, `CheckpointSlopeUp/Down`,
  `CheckpointSlope2Left/Right` (banked traverse, 1×3 wide),
  `WallCheckpointLeft` (on wallride), `RoadIceWithWallCheckpoint*`.
- Effect blocks: `<Family>SpecialTurbo`, `SpecialBoost`, `SpecialBoost2`,
  `SpecialNoEngine(Slope2)`, `SpecialSlowMotion`, `SpecialNoBrake`,
  `SpecialReset`, `RoadTechPenalty`. Placed as pads on route cells
  (direction law 1 applies). NoBrake pads sit on the ENTRY cell before 90°
  corners.
- `GateExpandable{Finish,Checkpoint,SpecialBoost,SpecialBoost2,SpecialNoEngine,
  SpecialReset}`: 1×1 gate PANELS that tile into N×M walls/columns across the
  route (3×3 air finish, 4×4 reset wall, 1×6 trench column, 3×2 boost wall).
  Bidirectional; often free-placed (report (-1,0,-1)).
- Item gates and boost items: see orientation.md.

## Support & structure (scenery that carries track)

- `TrackWall*Pillar` stacks under elevated road — profile matches the piece
  above (Straight/Curve2/ChicaneX2/DiagRight variants);
  `TrackWallDeadendRoundPillar` = dead-end perch for start/finish gates;
  `TrackWallArch1x1SideTop` = underpass arch.
- `DecoWallBasePillar` stacked columns = canyon/mesa/terrace terrain (often
  80–97% of a map's block count).
- `Structure*` (Base/Pillar/Deadend/trusses), `Canopy*` (End caps are
  drivable ramps), `Stand*` (grandstands), `TechnicsScreen*`, `Stage*`.
