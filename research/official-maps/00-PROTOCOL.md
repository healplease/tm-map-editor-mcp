# Official Map Study — Protocol & Calibration Notes

Goal: analyze the first 15 maps of Official Summer 2025 and Fall 2025 campaigns
(30 total, in `Maps/Downloaded/Official/`) to learn how real Trackmania tracks
are built: block connectivity, elevation, banking, transitions, scenery, and
item usage. Findings feed a `.claude/skills` map-building skill.

## Per-map analysis protocol (context-safe)

1. `switch_map("Downloaded/Official/<name>.Map.Gbx")`
2. `find_waypoints()` — gates come as blocks (grid coords) or items (game units).
3. Census WITHOUT fetching everything:
   - `get_blocks_in_area(0,0,0, 64,44,64, limit=1)` → `total_matching` = block count
   - same with `name_contains` per family for a histogram
     (families: RoadTech, RoadDirt, RoadBump, RoadIce, RoadWater, Platform,
      OpenTech, OpenDirt, OpenGrass, OpenIce, Deco, TrackWall, Structure,
      Canopy, Stand, Water, Gate, Special, Technics, Stage)
   - `get_items(limit=1)` → item count; `get_items(waypoints_only=True)` for gate items
4. Fetch FULLY only the driving line families (usually < 150 blocks):
   `Road`, `Open...Road`, `Platform` (watch out: PlatformTech may include huge
   scenery bases — check counts first), `Gate`, `Special` (boost/turbo/reactor
   blocks), water ramp roads.
5. Items: fetch waypoint items fully; fetch gameplay-effect items
   (name contains Boost / Turbo / Reactor / NoEngine / SlowMotion / Fragile /
   NoBrake / NoSteering / Cruise) fully; scenery items only as name histogram
   via filtered counts of common words (Tree, Rock, Cactus, Flag, Spot, etc.)
   or one page of 100 names.
6. Trace the route start → CP1 → … → finish by chaining adjacent road blocks
   (adjacent = ±1 in X or Z at compatible Y, or slope Y-steps).
7. Write `research/official-maps/<NN>-<season>-<num>.md` (see template below).

## Known pitfalls / calibration (from Summer 2025 - 01)

- `DecoWallBasePillar` floods results: elevated Deco*/Stand/Structure scenery
  sits on stacked base-pillar blocks repeated at every Y below (support
  columns). Exclude them from route analysis; count them once for scenery.
- Waypoint gates in Summer maps are often BLOCKS from mixed families:
  `RoadTechCheckpoint`, `OpenTechRoadCheckpointSlope2Left`,
  `OpenDirtRoadCheckpoint`, `RoadDirtFinish`, start `PlatformTechStart`.
  Don't assume the RoadTech family.
- Items `grid_y` = floor(y_game/8) does NOT equal block grid Y. Hypothesis:
  `block_grid_y ≈ floor(y_game/8) + 8` (ground block Y=9 ↔ item y≈8 game
  units). VERIFY on maps with item checkpoints and record evidence here.
  grid_x/grid_z (÷32) appear correct as-is.
- Standard map is 48×40×48; ground Y=9; water surface blocks (WaterDirtRampRoad
  etc.) appear at Y=9.
- Total blocks ~640 / items ~575 on the simplest map — always census first.

### 2026-07-02 (Summer 01–03 pass)

- **Item Y CONFIRMED: `block_grid_y = floor(y_game/8) + 8`.** Evidence:
  Summer 01 `PalmTreeMedium` y_game=34 → 12, stands on zone block (24,12,30);
  Summer 03 `Flag16m` y_game=27 → 11, stands on `RoadTechCurve3` at (22,11,30).
  Items sit 0–3 game units above the nominal block surface (terrain offset),
  so round down. grid_x/grid_z (÷32) are correct as-is.
- **Gate `direction` is OPPOSITE to travel: travel_dir = (direction+2) % 4.**
  Verified on all 16 gates of Summer 01–03 (e.g. S01 start (36,14,19) dir=1
  with track only to its west; S03 CP4 (31,11,28) dir=2 entered from z29
  heading north). Also fits asymmetric non-gate blocks (a `RoadTechSlopeBase`
  dir=1 has its high end to the WEST). Matches CLAUDE.md's own dir=0 start +
  increasing-Z example.
- Slope anchor convention: Slope2 blocks anchor at their LOW corner; steep
  `...2`-suffix pieces (`Slope2End2`, `Slope2Start2`) are 2 cells long and drop
  2 Y-steps per cell (verified via get_block_info: `PlatformDirtSlope2End2`
  size 1×3×2).
- find_waypoints can return a PHANTOM out-of-bounds gate (Summer 03:
  `PlatformTechFinish` at (-1,0,-1)) — discard entries with negative coords.
- Wide finish lines are TWO adjacent finish blocks (Summer 02:
  `PlatformDirtFinish` at (28,10,35)+(29,10,35)); expect duplicate waypoints.
- Turbo/boost may be a BLOCK, not an item (`PlatformDirtSpecialTurbo`) — census
  block names for `Special` too before concluding a map has no speed elements.
- Seasonal scenery items are cluster-props named by season prefix and vary per
  map: Summer 02 has 637 items named `Summer`, Summer 03 has 617 named
  `Spring*` — histogram with those prefixes on campaign maps.
- Canyon/terrace scenery = stacked `DecoWallBasePillar` (85% of blocks on
  Summer 02: 1421 of 1676) — never fetch Deco unfiltered.

### 2026-07-02 (Summer 04–06 pass)

- **The "opposite" convention generalizes to multi-cell blocks:** world open faces
  of a placed block = get_block_info's dir=0 faces rotated by (direction+2)%4.
  Evidence (S05): `RoadDirtTiltTransition2UpRightCurveIn` local faces N+E; placed
  at (18,15,28) d2 it verifiably connects north (x=18 road column) + east (z=29
  leg) = rotation by (2+2)=0. Its mirror `UpLeftCurveIn` at (18,15,33) d0 connects
  east+south = local N+W rotated by 2. Do NOT use get_block_info's "at dir=N"
  rotated summary as-is; confirm with adjacency.
- **EXCEPTION to the gate direction rule:** `GateExpandableFinish` walls trigger
  from both sides and their `direction` may not encode travel (S05 finish d3 but
  geometry forces WEST=dir itself; S04 finish d0 fits travel=dir+2). Start/CP
  blocks still obeyed travel=(dir+2)%4 in all 11 cases of S04–06. Derive finish
  travel from geometry when the gate is an expandable wall.
- Item-Y rule `block_y = grid_y + 8` re-confirmed 4× (S04 CP y13, S05 CP pair y14,
  S06 CP y10 + boost items y12).
- `GateExpandable*` blocks tile into N×M gate WALLS: S04 finish 3w×3h in mid-air
  (wallride exit), S04 `GateExpandableSpecialReset` 4w×4h across a hill, S05
  finish 1w×6h column + wings over a trench. Effect pattern: boost items on a
  slope + reset gate wall after = temporary speed section.
- Boost/turbo comes in both forms: ITEM `GateSpecial24mBoost` (pitch-matched to
  slope) and BLOCK `Platform<Surface>SpecialTurbo`. S05/S06 have none at all.
- Item checkpoint gates rotate freely: diagonal item CPs at 45° (S05, paired
  `GateCheckpointLeft16m`+`Right16m`) and −30° mid-air 32m gate across a gap jump
  (S06). Use item gates for any non-axis-aligned or airborne crossing.
- Wallride kit per surface: `...LoopStart` (quarter-pipe up), `...WallStraight`
  (stackable vertical wall), `...WallCurve1/2/3x4` (turns while on the wall).
  S04 chains them into a wallride→air-finish; S05 rings a 3×3 deck with them for
  a 180° U-turn; `PlatformTechLoopStart1x2Side` = 1-level deck-to-deck transfer.
- Elevated roads stand on `TrackWall*Pillar` stacks whose profile matches the road
  piece above (Straight/Curve2/ChicaneX2Left/Right variants) — S04/S05/S06.
- Jump idiom (S06): flat road end at speed → 32m item gate mid-air → land on a
  WIDE row of `Slope2Start` (5 blocks) + `OpenTechZone*` apron with run-off cells.
- `CanopyEndSlopeBase*` end-caps are drivable ramps (S05: y12 deck → y9 trench).
- A phantom out-of-bounds waypoint appeared again (S04 `PlatformPlasticFinish` at
  (-1,0,-1)) — the discard rule is systematic, not a one-off.
- Special campaign maps may use embedded CUSTOM items whose names are full paths
  (S05: 2979/3316 items are `TM5TH_Assets_V1\Items\...`); seasonal-prefix
  histograms find nothing — sample one item name first to learn the prefix.

### 2026-07-02 (Summer 07–09 pass)

- **Tilt (banked) road blocks are 2 Y-cells tall and clip flat road at
  anchor+1 on their "Down" ends** (get_block_info `RoadDirtTiltTransition1/2
  DownRight`: size y=2, upper unit carries the flat clip). So a flat straight
  at y11 between tilt transitions anchored y10 is CORRECT (S07 finish "banked
  wave"). SnowRoad Tilt2 pieces go further: 3 Y-cells tall (2×3×2 for
  Curve2/Transition2 — bank rise 2 Y-steps = 26.57°).
- **Theme converters exist and clip like tilt pieces** (RoadTech side at
  anchor+1): `RoadTechToThemeSnowRoad(X2)`, `RallyCastleRoadToRoadTech`,
  `RoadTechToRoadIce`, `RoadTechToRoadDirt`, `TrackWallToRoadDirt`,
  `PlatformTechToRoadTech`. Two converters back-to-back = zero-length splice
  between themes (S09 castle↔platform).
- **RallyRoadDirt family = 2 lanes per block** (Low at embankment base, High on
  crest); `LowToRoadDirtUp*`/`HighToRoadDirtDown*` convert at either level;
  `HighToLow{Up,Down}Curve2Right` 2×2×2 corners swap lanes while turning (S07).
- **Wall-ridge riding**: `TrackWallToRoadDirt` (1×1×1, single road clip) ramps
  dirt road onto wall tops; ride `TrackWallStraight`/`DecoWallBasePillar`/
  `DecoPlatformToDecoWall` ridge lines (S07 middle section).
- **Deco terrain is drivable**: S08 races over `DecoPlatform*Base` tops and
  `DecoPlatform*SlopeBase`/`DecoHill*Slope2*` faces as an open multi-lane
  mountainside; `Platform<Surface>SlopeBase` cells chained 1-down-per-cell make
  continuous fall lines with mid-cascade surface changes (Tech→Dirt→Ice→Grass).
- **Item gates conform to track planes**: pitch = atan(1/2) ≈ 0.4636 rad lies
  flush on a Slope2 slope (S08 CP pair 32m+24m side by side); roll = ±0.4636
  lies flush on a Tilt2 bank (S09). Item yaw = facing = opposite travel
  (yaw 180° ↔ N/S crossing, ±90° ↔ E/W); gates trigger from both sides.
  Composed pitch=roll=π ≡ pure yaw flip (S08 finish item) — normalize.
- **Boost-then-ice**: `GateSpecial32mBoost` item immediately before an ice
  section; contain the slide with `RoadIceWithWall*` walls
  (`RoadIceToRoadIceWithWallLeft/Right` add/remove walls, `WithWallCurve3`,
  `WithWallCheckpointLeft`) — S08.
- **Ice/walled/dirt CP variants**: checkpoints exist per-theme
  (`RoadIceWithWallCheckpointLeft`, `RoadDirtCheckpointTiltLeft`,
  `PlatformDirtCheckpoint`, `PlatformGrassFinish`, `OpenTechRoadCheckpoint`) —
  keep censusing "Checkpoint"/waypoints across ALL families.
- **Scenery trap lines**: S08's decorated frozen creek is physically drivable
  but skips CPs; S07's grass spur re-enters via `RoadDirtBranchTShaped` +
  `RoadDirtSlopeBase` ramp. Not every drivable chain is the route — verify CP
  coverage when tracing.
- `RoadTechCurve5` = 5×5 sweeper occupying only the diagonal band; corner
  cells stay free for other blocks.
- Dead-end pillar perches: start (S07) and finish (S09) gates sit on
  `TrackWallDeadendRoundPillar` columns.
- Item-name sampling matters: S08 items are 54% custom `TM5TH\...` paths
  (Glitter overlays, Presents) + `LightCube*` props; S07/S09 are `Spring*`
  tufts/trees + `RoadSign*`. Always sample one unfiltered page before
  histogramming.
- Item counts by filter can undercount vs total (S07: 789 "Spring" of 934
  total yet every sampled page was Spring-named) — treat filtered counts as
  lower bounds.

### 2026-07-02 (Summer 10–12 pass)

- **FREE-BLOCK MAPS (Summer 12): the entire track can be free-placed blocks.**
  find_waypoints then returns ALL block waypoints at (-1,0,-1) (systematic, not
  the single-phantom case). get_blocks_in_area with a 0..64 box EXCLUDES free
  blocks; a box that includes cell (-1,0,-1) (e.g. x_min=-2) returns them with
  names but NO usable coords/dirs. Census both: grid total vs (-2..64) total
  gives the free-block count (S12: 981 grid + 277 free). Route tracing falls
  back to ITEM waypoints only.
- **Item gate yaw SIGN does not encode travel** (gates fire both ways): S10 CP3
  yaw≈0 and CP4 yaw≈π both crossed northbound; S11 item CP yaw=+π/2 crossed
  eastbound. Only the axis (yaw mod π) is meaningful. Block gates still obey
  travel=(dir+2)%4 (7/7 on S11).
- Name-filter contamination: `"Open"` matches `LoopEnd` (case-insensitive
  "opEnd"); `"Platform"`/`"PlatformDirt"`/`"PlatformGrass"` match
  `DecoPlatform*` terrain — fetch and subtract Deco-prefixed names locally.
- **Vertical launch finish** (S10): `<Surface>LoopStart` quarter-pipe +
  `WallStraight4` above + `GateFinish32m` ITEMS at pitch ±π/2 (horizontal
  plane) 2–5 blocks up — finish crossed flying vertically.
- **Banked-traverse CP**: `PlatformTechCheckpointSlope2Left` is 1×3×1 with
  spawn roll −26.565° — the car crosses a wide Slope2Start/Slope2Straight
  hillside SIDEWAYS; travel = (dir+2)%4 of the CP block (S10; also used
  free-form in S12). Sibling `PlatformTechWallCheckpointLeft` puts a CP on a
  wallride wall.
- Wide item-CP barriers: butt 32m gates (Left|Center32mv2×2|Right = 128m, S10);
  on banked hillsides use a STEPPED row (Left32+Center8mv2+Right32 sharing
  pitch/roll, each ~6 game units higher, S12). Free-terrain gates combine
  pitch AND roll to lie flush on compound slopes (all S12 item CPs).
- Wallride vocabulary confirmed: two LoopStart walls at 90° + LoopEnd row +
  `LoopEndCurve3In` top corner = bowl turn (S10 dirt);
  `WallCurve3x4` at adjacent corners = 180° U-turn at height onto a parallel
  deck, landing on `LoopStartCurve3In` (S10); `LoopStart1x2Side` rows =
  up-and-sideways crest transfer, `Slope2LoopStart` doubles as a descent
  quarter-pipe (S11); `Diag1Wall4Up/Down*` enter/exit walls diagonally (S12).
- Jump ONTO a quarter-pipe: `RoadTechRampMed` → land on `Slope2Straight`
  feeding `<Surface>Slope2LoopStart`, exit along the crest via
  `DecoWallLoopEnd1x2Center*` (S11).
- Diagonal lanes have theme converters too: `RoadTechToRoadDirtDiagLeft
  StraightX2`, `PlatformTechToRoadTechDiagLeft`, `RoadDirtDiagLeftStart
  StraightX2` — 45° lanes can change surface mid-run (S11).
- `RoadDirtTiltTransition2Up1RightChicane`: un-banks + shifts one cell +
  drops 1 Y in a single 2-long piece (S11).
- Turbo/boost BLOCK rows follow travel=(dir+2)%4 (S10 4-wide
  `PlatformTechSpecialTurbo` row); S12 uses free `RoadTechSpecialBoost2`/
  `PlatformTechSpecialBoost` + `GateExpandableSpecialReset` wall (S04 pattern).
- Waterfall idiom (S11): elevated `WaterDirtStraight` canal ending in
  `WaterDirtStraightToWaterWall` + stacked `WaterWallPillar` = waterfall into a
  ground `PlatformWaterRampBase` pond.
- Anniversary campaign scenery: `TM5TH\...` custom items again (S10 2361,
  S11 1366, S12 35) — glitter overlays wrapped in 3D around route geometry,
  AnniversaryText structures; plus `Summer*` props and plain `Summer`/`Spring`
  tufts. `Flag8m` lines mark track edges (S12: 202).

### 2026-07-02 (Summer 13–15 pass)

- **Terrain-only maps go further than S08**: S13 has ZERO Road*/Special blocks —
  one `PlatformGrassStart` + item gates; the whole route is Deco terrain
  (`DecoWallBaseGrass` terrace tops, `DecoPlatform*Slope*` faces,
  `DecoCliffDirtTop*` canyon) plus a `WaterDirtRampRoad` pond. Census can
  legitimately find no road family at all.
- **Boost-coupled checkpoints (S13)**: `GateSpecial*Boost` items stacked at CP
  items — same x/z and yaw (incl. π/4 diagonals), ~7 game units below the CP
  item origin — CP + boost taken in one crossing. Descent CPs put the boost on
  the exit side; climb CPs put it just before the gate at the crest.
- **Shallow water is drivable**: `PlatformWaterRampBase` cells pave splash
  pools at ANY Y (S14: y10/y12/y13/y18 "water staircase"). Roads may END into
  a pool one Y below — intentional splash transition (S14 start). S13 crosses
  a `WaterDirtRampRoadStraight`-banked pond with a CP wall mid-water.
- **Free-placed effect gate BLOCKS**: S14 has 34 free
  `GateExpandableSpecial{Boost,Boost2,NoEngine,Reset}` panels — like free
  waypoints they all report (-1,0,-1) and only appear when the census box
  includes cell (-1,0,-1). Always diff grid-box vs (-2..64)-box counts for the
  Gate family too, not just when find_waypoints looks odd.
- `Special*NoBrake` pads sit on the ENTRY cell immediately before 90° corners
  (S14: PlatformTech variant at water level, RoadBump variant on a deck).
- **Stacked-corner spiral (S14)**: the identical banked hairpin trio
  (`TiltTransition2UpLeftCurveIn`+`NarrowTiltLeft`+`TiltTransition2DownRightCurveIn`)
  at y12 AND y14 on the same x/z footprint; likewise two `RoadBumpCurve4` U-turns
  stacked at y18/y20 — compact climbs reuse one corner footprint twice.
- Two `Curve4` blocks butted (d1 + d2 at the same z) = a clean 180° U-turn;
  Curve4 is 4×4 with local N+E faces (verified RoadBumpCurve4).
- Converters have slope variants: `RoadTechToRoadBumpSlopeUpX2` climbs while
  converting (S14).
- **Multilap anatomy (S15)**: `RoadTechMultilap` block = lap line, but the
  spawn is a separate START ITEM (`GateStartRight16m`) on a one-way spur
  (`RoadTechNarrowCenter` pedestal → `SlopeBase` drop → `RoadTechSpecialTurbo`)
  that merges into the circuit. find_waypoints reports it as source=item,
  waypoint_type=Start.
- Banked-circuit vocabulary (S15): `RoadTechTiltSwitchLeft` flips bank side
  mid-straight; `TiltCurve4` = banked 4×4 sweeper; `RoadTechSlopeUBottomX2` =
  compression dip; chicanes exist in Tilt AND Slope variants
  (`ChicaneX2TiltLeft`, `ChicaneX2SlopeRight`); banked CP variants
  `RoadTechCheckpointTilt{Left,Right}` keep CPs inside banked sections. All
  block gates in S13–15 obeyed travel=(dir+2)%4 (7/7).
- 160m-wide CP: Left32m + 3×Center32mv2 + Right32m items butted in a line
  (S14 lake shoreline) — the whole lake entry is one checkpoint.
- Scenery counts can be 10× blocks: S15 = 1856 blocks vs 17595 items
  (7667 TM5TH Glitter overlays, 4657 `Inflatable*` pool-toy borders placed
  rolled/pitched ±π/2 as low walls, 867 Balloons, 2127 Spring props).
  S13's only prop family is palms (1084 Tree items, zero Spring/Flag/TM5TH) —
  histogram "Tree" too, not just season prefixes.

### 2026-07-02 (Fall 01–03 pass)

- Gate rule travel=(dir+2)%4 held 18/18 (block gates only; no item gates,
  no expandable finishes in Fall 01–03).
- **Seasonal item prefix follows the map THEME, not the campaign**: Fall 01/02
  items are `Fall*`, Fall 03 (ice map) uses `Winter*` + `FirSnowTall`.
  Sample one item before histogramming (rule re-confirmed).
- **`<Surface>SlopeStart2x1` / `SlopeEnd2x1`**: gentle slope pair, 1 wide ×
  2 long × 1 Y (get_block_info verified; dir0 LOW end = north, high end
  clips at anchor+1). Start = bottom transition, End = top. Chained
  Start→End = smooth 4-cell 2-Y grade (F03 climb); Up-pair then Down-pair
  on one axis = symmetric crest hump / pre-finish launch (F03); cross in
  reverse order to descend (F02 finish descent).
- **`<Surface>SlopeBaseCurve2Left/Right`**: 2×2×2 climbing 90° corner;
  entry face LOW (anchor Y), exit face HIGH (anchor+1), names read in
  CLIMB direction (a "Right" crossed downhill is a left-hander). Stack
  alternating with chicane jogs = spiral hill-climb, 1 Y per corner
  (F02: 3 corners y9→13 in ~6×6 cells); two chained head-to-tail = 180°
  climbing U-turn (+2 Y in 4 cells). Face-rotation rule
  world=local·rot((dir+2)%4) verified on 5 placements.
- **Diagonal drift-climb lane swap** (F01, used 3×): two parallel
  `Platform*Base` lanes offset 1 Y with a 1-wide `Platform*SlopeBase`
  strip between; the car drifts diagonally up the strip mid-run. Wide
  SlopeBase aprons also FUNNEL: make the upper shelf narrower and the car
  self-centres.
- Sweepers (`RoadTechCurve4/5`) can bridge a `Water<Surface>RampRoad` moat
  ring 2 Y below the apex, edged with WaterWall(+Pillar)+DecoCliffTop (F01).
- Castle kit as finish furniture: finish straight on a
  `RallyCastleWall*Pillar` tower, spliced via `RallyCastleRoadToRoadTech`,
  with `RallyCastleRoadSlopeUBottom` curbs as runoff (F01).
- RoadIce wall-side management: `RoadIceToRoadIceWithWallLeft/Right`
  put the wall on the OUTSIDE of the next corner; walled corner/CP/slope
  variants exist (`RoadIceWithWallSlopeBaseCurve2Right` = one-piece
  descending walled corner); short naked `RoadIceStraight` windows are
  deliberate (F03 marks one with two 3-high `ShowFogger8m` fog columns).
- Free blocks at (-1,0,-1) appear even on ordinary maps as SCENERY
  (Structure*/TechnicsScreen*/StageTechnicsLight: 5 on F01, 2 on F02) —
  a nonzero grid-vs-(-2) census diff no longer implies free-form route.

### 2026-07-02 (Fall 04–06 pass)

- Gate rule travel=(dir+2)%4 held 14/14 on block gates (F04 4, F05 start, F06 9).
  Item-Y rule re-confirmed on all item gates (e.g. F05 CP y_game=74 → block y17).
- **Roll-flush item CPs**: when a gate's WIDTH axis runs up a Slope2 face
  (yaw≈0 across an E-rising slope), the flush angle is ROLL=±0.4636, not pitch
  (F04 stepped pair Right16m@y15 + Left32m@y17, both roll=0.4636) — pitch and
  roll rules are the same atan(1/2), chosen by which gate axis climbs.
- **Terrain maps can use BLOCK waypoints**: F04 embeds PlatformGrass
  Start/Checkpoint/Finish directly in DecoPlatform terrain (S13 used items only).
- **Ice-bowl momentum routing (F05, zero road blocks)**: steep 5-wide
  `PlatformIce` Slope2 fall line DOWN into a basin, equal slope UP the far
  wall; the CP item wall stands exactly at the crest and a grippy
  `PlatformTechBase` pad sits right behind it. CP/finish walls are placed on
  exact grid-boundary pad edges (x=512), firing at the surface change.
- **Descending quarter-bowl corner**: stack `Slope2Curve3In` → `Curve2In` →
  `Curve1In` (one per 2-Y level, shrinking radius) where two Slope2 walls
  meet — 90° turn while dropping 6+ Y with no flat (F05).
- `Slope2Start2`+`Slope2End2` chained = steep ±4 Y in 4 cells (each piece
  2 cells / 2 Y, F05 finish climb).
- **Slope-chicane ladder (F06)**: `RoadTechChicaneX2/X3Slope{Left,Right}`
  climb 1 Y per cell while jogging one lane; alternated L/R on one row they
  form a straight 11-Y climb (get_block_info ChicaneX3Slope = 2×4×3, entry
  clip y0 / exit y3). Lead-in `SlopeStart2x1`, cap with stacked 1×1
  `TiltCurve1Up/Down*` pairs (each pair steps 1 Y while S-turning).
- **Platform-CP splice**: `PlatformTechToRoadTech` converter + 
  `PlatformTechCheckpoint` = full-width flat CP dropped into a banked RoadTech
  run for a single cell (F06). CP variants keep gates in-flow:
  `RoadTechCheckpointSlopeUp` (on grades) joins the known Tilt CP variants.
- Finish-straight gimmick pieces (all 1×1, plain N/S clips):
  `RoadTechNarrowSide` (wall one side; alternate d1/d3 to zigzag),
  `RoadTechNarrowCenter` (center post), `RoadTechHole` (deck gap) — F06 chains
  all three right before the finish line.
- Sparkler items are the Fall-campaign light fences: `Sparkler8m` in
  yaw-stepped arcs following corners/climbs (F04, F06 chicane ladder),
  `Sparkler16m` butted end-to-end as straight glowing guard rails (F05).
  `RallyBarrier` accepts small pitch (−0.038) to hug ground grade (F04).
- F05 free blocks (12) were all scenery screens/supports at (-1,0,-1) —
  reinforces the F01–03 rule that free blocks ≠ free-form route.

### 2026-07-02 (Fall 07–09 pass)

- **`RoadTechDiagRightLoop6X/11X` = half-loop blocks; two back-to-back = a
  full 360° vertical loop.** get_block_info: 6X is 3×6×1, 11X is 4×11×2,
  clips ONLY on one face (south in dir=0): 2 entry clips at y+0, 2 exit
  clips at top (y+5 / y+10), shifted one cell sideways (the "DiagRight"
  corkscrew lane offset keeps entry/exit lanes from colliding). Pair one
  opening each way across a shared boundary plane: equal halves (6X+6X,
  F08 ground loop) = flat loop, heading preserved; unequal (6X up at y28 +
  11X down to y23, F07) = loop with net −5Y drop. Align top clips:
  small.anchor_y+5 == big.anchor_y+10.
- **Nested sweepers**: `RoadTechCurve5` (5×5) and `RoadIceCurve4` (4×4) on
  overlapping footprints interleave (each occupies only its diagonal band)
  = twin-surface twin-lane corner (F07). Lane split made by putting CP +
  `PlatformTechToRoadTech` on one deck row and `RoadTechToRoadIce` on the
  adjacent row.
- **Half-pipe channel**: two `<Surface>LoopStart` columns facing each other
  (d1|d3) in adjacent x-cells = U-channel along Z; F07 caps it with a
  `GateExpandableFinish` wall spanning the whole cross-section (2w×8h).
- **Slope-face traverse routing** (F08): wide Slope2 faces crossed SIDEWAYS
  are full route sections; CP options are the block
  `Platform<Surface>CheckpointSlope2Right/Left` embedded in the face or
  roll=±0.4636 item gates. `PlatformTechSlope2StraightWithHole24m` /
  `PlatformPlasticSlope2StraightWithHole24m` punch holes in faces as
  hazards. A wide Slope2 field rising off an open zone doubles as a banked
  180° berm hairpin (no curve blocks).
- **Speed-effect block set grows**: `PlatformTechSpecialNoEngineSlope2`
  (engine cut on a grade, F08 before a CP);
  `GateExpandableSpecialBoost` tiles into m×n boost WALLS placed on the
  route as a grid-cell wall (F08 3w×2h at a descent foot).
- **1-Y ledge drop**: two flat `RoadTechStraight` butted with anchor Y
  differing by 1 — car drops 8 units off the end; used mid-descent (F09).
- More converters/variants seen: `PlatformTech/PlatformPlastic/DecoPlatform
  ToDecoWall` (route onto DecoWall ridge tops, F08),
  `PlatformPlasticToRoadTech`, `RoadTechTiltTransition2UpRightCurveIn`
  (un-bank + 90° turn in one piece, F09), CP variants
  `RoadTechCheckpointSlopeDown`, `RoadTechCheckpointTiltRight` (in-flow
  gates on grades/banks), `RoadTechDiagRightCheckpoint` (diagonal-lane CP).
- PlatformPlastic is a full drivable surface family (F08: curves, Slope2,
  TiltTransition, SlopeBase, ToDecoWall, CheckpointSlope2Right).
- Gate rule travel=(dir+2)%4 held 16/16 block gates across F07–09; item
  finish gates butted with yaw 0 and π (mirrored frames, same axis)
  re-confirm yaw sign is cosmetic.
- Census scale check: F09 has 9210 blocks, 97% Deco (mountain massif) with
  only 55 road blocks — road-family fetches stay tiny even on huge maps.

### 2026-07-02 (Fall 10–12 pass)

- **Tilt-transition clip rule refined (fixes S07 note): `TiltTransition*Up*`
  pieces clip flat road at ANCHOR Y; `TiltTransition*Down*` clip flat at
  ANCHOR+1.** Verified on F11's z15 row: flat `RoadDirtStraight` at y14
  between Up pieces (anchor y14), flat `RoadDirtSpecialSlowMotion` at y15
  between Down pieces (anchor y14).
- **TrackWall is a driven surface kit, not just pillars** (F10):
  `TrackWallTiltStraight`, `TiltTransition2Up{Left,Right}(CurveIn)`,
  `ChicaneX3Left` (2×1×3, N clip at one corner / S clip at the diagonal
  corner — jogs the lane one cell), `Hole`, `TiltHole` (drop windows; TiltHole
  doubles as intended ridge exit), `SlopeStart2x1` (1×1×2, single clip at the
  top end) and `SlopeUTopX2` (crest hump) — ground-level wall = drivable BERM.
  Measured wall-slope top grade: item CP flush at pitch ≈ 0.216 rad (flatter
  than Slope2's 0.4636).
- **Full vertical loop in dirt**: two `RoadDirtDiagLeftLoop6X` butted d2|d0
  across a cell boundary = 360° loop, level entry/exit, heading preserved,
  1-cell corkscrew lane offset; feed/exit with `RoadDirtDiagLeftStartStraightX2`
  45° lanes (F11) — the F07/F08 RoadTech pattern generalizes per-surface.
- **Underpass-under-start** (F11): `TrackWallArch1x1SideTop` + pillar carry
  the start block; the lap returns through the arch 2 levels below on
  `OpenDirtZone*` cells. Also vertical stacking: a 1-cell `PlatformDirtBase`
  bridge pad with an item CP 3 Y above the finish line (same x,z).
- `RoadDirtSpecialSlowMotion` exists (first SlowMotion special seen); placed
  on the only flat cell between two banked sections, before a narrow tilt
  piece (`RoadDirtNarrowTiltRight`) + compound-flush item CP (pitch 0.088 +
  roll 0.254 mid-transition).
- **Chevron sign idioms**: `RoadSignC` fanned in ARCS around banked corners
  (4–5 signs, yaw stepped ~0.25–0.4 rad, heights tracking the bank, F11);
  laid FLAT (pitch π/2) on slope faces as painted arrows (F10).
- **Wallride-bowl maps (F12)**: start can be an ITEM `GateStartRight32m`
  pitched (0.41) on a quarter-pipe base; CP items sit flush on pipe/wall
  faces at pitch 0.9–1.45 rad (near-vertical crossing); two CPs may be
  stacked at different heights on ONE wall face; finish =
  `GateExpandableFinish` 1w×4h column filling a channel between walls,
  crossed wallriding/airborne. `PlatformTechLoopOutStart(Curve2In)` =
  overhang lip that flings the car OFF a vertical pipe (launcher).
  `PlatformTechWallStraight4WithHole24m` = dive-through window or wallride
  hazard. `GateSupport` items accept pitch π (hung upside-down).
- **Free blocks CAN be route elements**: F12 has a free-placed
  `GateCheckpoint` block and a free `PlatformTechLoopStart` among 52 free
  scenery (Structure/TechnicsScreen) — refine the F01–03 "free = scenery"
  rule: census names, don't assume.
- Terrain driving-level arithmetic: Deco/Platform base anchored Y has its
  surface at road-bed level of a road anchored Y+1 (item_y=(Y−9)*8+8+~2);
  a road at anchor Y+2 beside terrain anchored Y = clean 1-step ledge drop
  (used off banked corners onto mesas, F11).
- Theme-prefix rule again: F12 (arena map in the Fall campaign) uses
  `Spring*` items exclusively. F10 mixes Fall (355) + Tree (148, incl.
  SummerPalmTree); F11 is Fall-only (543).
- Gate rule travel=(dir+2)%4 held on all 10 block gates of F10–F11 and the
  F12 CP block (expandable finish exempt as before).

### 2026-07-02 (Fall 13–15 pass)

- Gate rule travel=(dir+2)%4 held 16/16 block gates across F13–15.
- **SlopeStart2x1 LOCAL frame clarified** (get_block_info): low flat clip is
  SOUTH at anchor y, high end north clips y+0 AND y+1. The F01-03 note
  "dir0 LOW end = north" is the WORLD frame after the (dir+2)%4 rotation —
  both statements agree; use local S=low + rotation for other dirs.
- **`<Surface>Slope2BaseCurve2Right/Left` = 2×2×3 corner dropping 2 Y**
  (verified: low clip east y+0, high face clips y+0..+2). Distinct from the
  1-Y `SlopeBaseCurve2` (F02). F13 uses it as a start-drop launcher.
- Item CP flush pitch on gentle `SlopeStart/End2x1` mid-face = 0.2165 rad —
  same value as F10's TrackWall slope grade.
- **Walled diagonal ice kit**: `RoadIceWithWallDiagRight{StartCurve2Out,
  StartCurve1Out,CheckpointRight,SwitchRight}` — 3×2 pieces stepping
  +2x+1z; SwitchRight flips the wall side mid-diagonal; supported by
  matching `TrackWallDiagRight*Pillar` stacks (F13).
- **Theme-prefix rule BROKEN**: F13 is an ice/snow map but uses `Fall`
  props (zero Winter/Fir items, unlike F03). Prefix is per-map aesthetic —
  always sample, never infer from surface theme.
- **Shared-cell diagonal surface seams (F14)**: two `<Surface>Diag1` (or
  `Diag1Slope2Up/Down*`) half-blocks with complementary directions occupy ONE
  cell, splitting it diagonally between surfaces (Tech|Grass). Item CPs at
  yaw π/4 gate the seam. Used at start, on slope faces, and at the finish.
- Boost-coupled CP with a BLOCK: item CP placed on the very cell of a
  `PlatformTechSpecialTurbo` (F14 summit deck); S13's idiom generalizes.
- Banked balcony: RoadTech Tilt run (TiltTransition2UpRightCurveIn →
  CheckpointTiltRight → TiltStraight → TiltCurve1DownLeft) cut into the
  middle of a wide Slope2 hillside (F14).
- `OpenGrassHillsShort*` = 1-cell mogul pieces; lane on a plateau crossed by a
  butted 64m item-CP line (F14). 192m CP line (6×32m butted) laid exactly on
  a half-pipe floor seam catches any line through the pipe (F15).
- **Quarter-piece full loop**: two facing `PlatformTechLoopStart` columns +
  `LoopEnd`/`Base` roof one cell apart = 360° loop (skinnable with
  `LoopStartSponsors`); wallride snake = parallel LoopStart wall corridors +
  stacked `WallCurve3x4` PAIRS (8-Y-tall corner) at alternating ends;
  vertical-launch finish pocket = LoopStart+WallStraight+LoopEnd both faces +
  free-placed `GateExpandableFinish` panels mid-air (F15).
- `RoadTechTiltHole` drop-exit used inside a banked horseshoe suspended over
  the landing road, with `RoadTechRampLow` as catch wedge below (F15).
- Decorative creek: `PlatformWaterBaseToRoadWater` + `RoadWaterCurve2` chain
  crossing ABOVE the track, ending in a DecoCliff waterfall (F14; extends the
  S11 waterfall idiom — RoadWater can also appear as pure scenery).
- Exit water up a grass wall: `DecoWallArchSlope2End(2)Grass` ramp +
  `DecoWallLoopEnd1x2SideGrass` crest row (F14).
- Barrier items hug curved walls by ROLL-stepping (~0.16 rad increments,
  F15 SnowBarrier rows on loop/pipe lips up to y25); Sparkler8m rails on
  diagonal lanes sit at yaw ±atan(1/2) (F13).
- Gate→turbo rhythm: 2-4 `RoadTechSpecialTurbo` blocks immediately after
  start/CPs so every stunt element is entered at speed (F15, 10 turbos).

## Note template per map

```
# <Map name>  (blocks: N, items: M, map_size X×Y×Z)
## Theme / one-line description
## Waypoints (ordered: start, CPs..., finish; block/item, name, pos, dir)
## Route trace (ordered list: name @ (x,y,z) dir — grouped into sections with
   commentary: straights, turn combos, elevation changes, banked sections,
   surface transitions, jumps/gaps)
## Block families histogram (count per family/prefix)
## Gameplay items (boosts etc.) and where they sit on the route
## Scenery patterns (what's used to decorate: families, notable combos,
   how supports/pillars/cliffs/hills frame the track)
## Lessons for building (3-8 bullets: reusable idioms discovered)
```
