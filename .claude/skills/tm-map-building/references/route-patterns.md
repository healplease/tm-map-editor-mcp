# Route Patterns from Official Maps

Reusable macro-idioms observed in Summer/Fall 2025 campaign maps 01–15.
Per-map traces with exact coordinates: `research/official-maps/*.md`.

## Map anatomy

- Waypoint skeleton: 1 start, 2–6 CPs, 1 finish (or `RoadTechMultilap` lap
  line for circuits). ~30–90 route blocks total, 20–60 s of driving.
- One signature gimmick per map (a loop, an ice bowl, a wallride snake, a
  water splash…), supported by 2–3 quieter sections.
- Routes reuse a compact footprint vertically: under/over crossings
  (underpass arch below the start; finish straight gap-jumping OVER the
  opening descent; CP bridge pad 3 Y above the finish cell).
- Start setups: flat pad, elevated perch on a dead-end pillar, downhill
  drop-start (start on `Slope2` top / `Slope2BaseCurve2` launcher), or splash
  start (road ends into a water pool 1 Y below).
- Finish gimmicks: narrow-squeeze straight (NarrowSide/NarrowCenter/Hole
  chain), crest-hump launch into the gate, banked hook, expandable-gate wall
  capping a half-pipe, vertical launch (quarter-pipe + wall + horizontal
  finish items mid-air).

## Elevation idioms

- **Spiral hill-climb**: `SlopeBaseCurve2Left/Right` corners (1 Y each)
  alternated with chicane jogs — 3 corners gain 4 Y in ~6×6 cells.
- **Stacked-corner spiral**: the SAME banked hairpin footprint duplicated at
  two Y levels (y12 and y14) — compact climbs reuse one corner twice.
- **Slope-chicane ladder**: `ChicaneX2/X3Slope{L,R}` alternated on one row =
  straight climb 1 Y per cell (11 Y ladders seen).
- **Descending quarter-bowl**: stack `Slope2Curve3In` → `Curve2In` →
  `Curve1In` (one per 2-Y level, shrinking radius) where two slope walls
  meet — 90° turn dropping 6+ Y with no flat.
- **Crest hump**: SlopeUp pair then SlopeDown pair back-to-back = launch.
  `SlopeUBottomX2` = compression dip.
- **Ledge drop**: flat straight to flat straight, anchor Y −1, no slope piece.
- **Ice-bowl momentum routing** (zero-boost maps): steep wide fall line down,
  equal slope up the far side, CP wall exactly at the crest, grippy
  `PlatformTechBase` pad right behind it.

## Corner idioms

- 90°: Curve1 (tight) … Curve5 (sweeper). 180°: two Curve1s, or two Curve4s
  butted (d, d+1), or a wide Slope2 berm field used as a banked hairpin
  (no curve blocks at all).
- Banked corners: TiltTransition Up → TiltStraight/TiltCurve/banked CP →
  TiltTransition Down. `TiltSwitch` flips bank side mid-straight;
  `TiltTransition2UpRightCurveIn` un-banks + turns in one piece.
- Nested sweepers: Curve5 outside + Curve4 inside on overlapping footprints
  (each occupies only its diagonal band) = twin-lane corner, optionally in
  two different surfaces (lane split via converters on adjacent rows).
- Wallride U-turn: `WallCurve3x4` pairs at corridor ends (stack two pairs for
  8-Y-tall corners); bowl turn = LoopStart walls at 90° + `LoopEndCurve3In`.

## Jump & stunt idioms

- Gap jump: flat lip at speed → (optional item gate mid-air) → land on a
  WIDE (5-cell) row of `Slope2Start` + open-zone apron with run-off.
- Jump ONTO a quarter-pipe: `RampMed` → land on `Slope2Straight` feeding
  `Slope2LoopStart`, exit along the crest.
- Full vertical loop: two `DiagLeft/RightLoop6X` butted (equal = flat loop) or
  `6X + 11X` (net −5 Y); OR quarter-piece loop: two facing LoopStart columns +
  LoopEnd roof one cell apart.
- Wallride snake: parallel LoopStart corridors joined by stacked WallCurve3x4
  U-turns; CP line laid on the half-pipe floor seam so any line triggers it.
- Banked horseshoe drop-out: `TiltHole` in a suspended banked loop,
  `RampLow` catch wedge on the road below.
- Slope-face traverse: cross a wide Slope2 hillside SIDEWAYS; gate it with
  `CheckpointSlope2Left/Right` blocks or roll-flush item gates;
  `Slope2StraightWithHole24m` punches hazards in the face.
- Diagonal drift-climb lane swap: two parallel deck lanes offset 1 Y with a
  1-wide SlopeBase strip between — car drifts diagonally up mid-run.

## Speed & effect idioms

- Gate→turbo rhythm: 2–4 `SpecialTurbo` blocks immediately after the start
  and after every slow gate, so stunts are entered at speed.
- Boost-coupled CP: boost item/block on the CP cell (or ~7 units below the
  item gate). Descent CPs boost on the exit side; climb CPs at the crest.
- Bracketed effect sections: boost items/wall in → `GateExpandableSpecialReset`
  wall out. NoEngine on a climb before a CP; SlowMotion pad on the lone flat
  cell before a narrow banked squeeze; NoBrake pad on the entry cell of a 90°.
- Boost-then-ice: boost immediately before an ice section, contained by
  `RoadIceWithWall*` walls.

## Surface-change idioms

- Converter blocks mid-run every 5–15 cells keeps maps varied; converters have
  slope and diagonal variants; splice two converters back-to-back for A→C.
- Mid-cascade surface change: chained `SlopeBase` fall line that swaps family
  every few cells (Tech→Dirt→Ice→Grass) on an open mountainside.
- Splash transition: road simply ends 1 Y above a `PlatformWaterRampBase`
  pool; chain pools at rising Y = water staircase.
- Terrain driving: route sections over `DecoWall` terrace tops, `DecoPlatform`
  slope faces, `TrackWall` berms and ridge lines — checkpointed by item gates
  when no gate block fits the terrain (reading maps: a map can have ZERO road
  blocks).

## Checkpoint placement style

- At natural flow points: crest of climbs, bowl exits, mid-bank, lane merges.
- In-flow variants keep geometry continuous (Tilt/Slope CP blocks).
- Wide barriers: butted item gates (64–192 m) across lakes, plateaus, pipe
  floors — used when the drivable line is wide or ambiguous.
- Item gates go diagonal (yaw π/4), pitched flush on slopes, rolled on banks,
  near-vertical on walls, or horizontal for airborne crossings.
- Multilap circuits: `RoadTechMultilap` block is the lap line; the actual
  spawn is a separate Start ITEM on a one-way spur merging into the lap.
