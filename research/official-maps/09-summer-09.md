# Summer 2025 - 09  (blocks: 481, items: 777, map 48×40×48)

## Theme / one-line description
Compact alpine climb showcasing THEMED block sets: **SnowRoad** (narrow
bobsled-style snow road with steep 26.57° "Tilt2" banking) and **RallyCastle**
(a castle-wall bridge). Start y10 → finish y16: banked snow U-turns and a
climbing banked complex, a castle-wall bridge CP, a platform deck with a 5×5
`RoadTechCurve5` sweeper, and an elevated dead-end finish. No boost items or
Special blocks.

## Waypoints (ordered by route)
| # | Kind | Name | Pos | dir/yaw | Notes |
|---|------|------|-----|---------|-------|
| S   | block | `RoadTechStart` | (31,10,24) | 0 | travel South (geometry-confirmed: only exit is the snow converter at z25) |
| CP1 | ITEM | `GateCheckpointCenter24m` | game (848,16,832) → block (26,10,26) | yaw 0 | on `SnowRoadStraight`(26,9,26), crossed heading S |
| CP2 | ITEM | `GateCheckpointRight32m` | game (767,55.9,784) → block (23-24,14,24) | yaw −90°, **roll −0.4636** | ROLLED 26.57° to lie flush on the banked `SnowRoadTilt2Straight`(24,13,24) |
| CP3 | ITEM | `GateCheckpointCenter16mv2` | game (712,42,752) → block (22,13,23) | yaw +90° | on the castle-wall bridge, crossed heading W |
| CP4 | block | `PlatformTechCheckpoint` | (24,16,22) | 1 | travel West along the top deck |
| F   | block | `RoadTechFinish` | (19,16,30) | 0 | travel South, on a `TrackWallDeadendRoundPillar` column |

Item-Y rule holds on all 3 item gates (e.g. y_game 55.9 → grid 6 → block 14 =
Tilt2Straight anchor 13 + 1; snow/tilt pieces clip flat road at anchor+1).

## Route trace
1. **Start (y10):** `RoadTechStart`(31,10,24)d0 heading S →
   `RoadTechToThemeSnowRoad`(31,9,25)d2 (theme converter; snow pieces anchor
   1 below their surface, like tilt pieces) → `SnowRoadStraight`(31,9,26)d2.
2. **Steep-banked U-turn #1 (surface y10):**
   `SnowRoadTilt2Transition2UpLeftCurveIn`(30,9,27)d2 banks S-travel into W →
   `SnowRoadTilt2Curve2`(28,9,27)d2 — a FULL-BANK 2×2 corner (2×3×2 cells,
   3 Y-cells tall, bank rise = 2 Y-steps = the 26.57° wall) W→N →
   `SnowRoadTilt2Transition2UpRight`(28,9,25)d2 un-banks heading N.
3. **Left-right to CP1:** `SnowRoadCurve1`(28,9,24)d0 N→W →
   `SnowRoadCurve2`(26,9,24)d3 (2×2) W→S → `SnowRoadStraight`(26,9,26)d0 with
   **CP1** 24m item gate, crossed heading S.
4. **Banked spiral climb (y10→y14 surface):** `SnowRoadSlope2Start`(26,9,27)d0
   — steep Slope2 (1×2×1, 2 Y-steps per cell) climbing S — into a knot of
   Tilt2 pieces that switchbacks up while banked:
   1-cell flick `Tilt2Curve1DownLeft`(26,10,28)d1 + `Tilt2Curve1UpRight`
   (25,10,28)d3 turns S→W on the bank; full-bank `Tilt2Curve2`(23,12,28)d2
   (x23-24/z28-29) W→N; `Tilt2Transition2UpRightCurveIn`(23,12,26)d3
   (x23-24/z26-27) N→E; `SnowRoadCurve1`(25,12,26)d1 E→N;
   `SnowRoadSlope2Start`(25,12,25)d2 steep climb N;
   `Tilt2Curve1DownRight`(25,13,24)d0 N→W → **`SnowRoadTilt2Straight`
   (24,13,24)d1** heading W — **CP2's 32m gate sits ON this bank, rolled
   −26.57° to match** (first rolled gate seen in this study).
5. **Castle-wall bridge (y13, surface y14):** the bank releases into a
   converter junction at z23: `PlatformTechToRoadTech`(24,13,23)d1 (road clip
   W) back-to-back with `RallyCastleRoadToRoadTech`(23,13,23)d3 (road clip E) —
   a zero-length RoadTech splice between two themes. West:
   `RallyCastleRoadStraightXCastleWallPillar`(22,13,23)d3 — a castle road
   riding a castle wall (`RallyCastleWallBranchCrossPillar` /
   `WallToTrackWallPillar` / `WallStraightPillar` stacked y9-12 beneath) —
   carrying **CP3**, the 16m gate crossed heading W →
   `RallyCastleRoadSlopeBase`(21,12,23)d3 ramps off the wall →
   `RoadTechToThemeSnowRoad`(20,12,23)d3 back to snow.
6. **West switchback (y12, banked 180°):**
   `Tilt2Transition2UpRightCurveIn`(18,12,23)d3 (x18-19/z23-24) banks W-travel
   into S; `Tilt2Transition2UpLeftCurveIn`(18,12,25)d3 (x18-19/z25-26) S into
   E; `SnowRoadCurve1`(20,12,26)d1 collects the return leg. (Exact rejoin into
   the spiral complex is partially inferred — the z26-29 Tilt2 pieces serve
   both leg directions; the map's tightest spaghetti.)
7. **Platform pad + drop-off (y13→12):** east of the junction a small
   `PlatformTechBase` pad (25-26,13,22-23) with `PlatformTechCurve2In`
   (26,13,23) inner-corner wall → `DecoPlatformBase`(27,13,22) → 8-unit DROP
   east onto `RoadTechToThemeSnowRoadX2`(28,12,22)d1 (RoadSignC items mark the
   drop at (28,~13,22)) → `SnowRoadStraight`(30,12,22)d1 E →
   `SnowRoadCurve1`(31,12,22)d0 E→S → `SnowRoadSlope2Start`(31,12,23)d0 steep
   climb S (on `SnowRoadPillar*` columns) →
   `Tilt2Curve2DownLeft`(30,13,24)d1 (x30-31/z24-25) full-bank S→W carve at
   ~y15 → releases W across a 1-cell gap beside `TrackWallHole`(27,15,23) onto
   `SnowRoadStraight`(28,15,23)+(28,15,22)d2 heading N (surface y16).
8. **Top deck (y16):** `PlatformTechBase` row (25-28,16,22) walled by
   `PlatformDirtToDecoWall` edges and `StructureSupportDeadend` posts →
   **CP4** `PlatformTechCheckpoint`(24,16,22)d1 travel W →
   `DecoPlatformToDecoWall(Curve1In)` edge cells (22-23,16,23).
9. **Curve5 sweeper + snow finish:** `RoadTechCurve5`(19,16,22)d3 — a 5×5
   block whose road occupies only the DIAGONAL band (corner cells stay free
   for other blocks) — sweeps W-travel into S →
   `RoadTechToThemeSnowRoadX2`(19,15,27)d2 (z27-28) + `RoadTechToThemeSnowRoad`
   (19,15,29)d0 sandwich a last snow segment → **`RoadTechFinish`(19,16,30)d0**
   heading S, perched on a `TrackWallDeadendRoundPillar` column (y14-15) —
   an elevated dead-end finish like S07's start.

## Block families histogram (total 481)
Deco* 289 (DecoWallBasePillar terraces, DecoPlatform bases/edges, DecoWall
Slope2/LoopEnd caps) · SnowRoad* 73 (35 drivable + 38 `SnowRoadPillar*`
support columns whose profile matches the piece above) · Structure* 43 ·
TrackWall* 28 · RallyCastle* 14 (1 road, 1 road-on-wall, 12 wall pillars) ·
PlatformTech 10 · RoadTech 10 (incl. 5 theme converters!) · PlatformDirt 3 ·
Technics screens ~8 · misc. 0 Special, 0 Water, 0 Gate blocks.

## Gameplay items
None (no boost/reactor/effect items). 3 item CP gates (see waypoints) — the
map's novelty is CP gates conformed to the track: one ROLLED to a 26.57° bank,
plus block CP on a platform deck.

## Scenery patterns
- Items (777): `Spring`/`SpringTree*` vegetation 523; `RoadSign*` 66 (arrow
  signs at the drop-off and banked corners — first heavy signage use seen);
  remainder screens/props. TechnicsScreen4x1/6x1/155 blocks dress the deck
  and spiral; StructureDeadend/SupportDeadend posts fence the deck.
- Theme supports: SnowRoad has its own pillar family (`SnowRoadPillarStraight/
  Curve1/Curve2`), RallyCastle walls stack their own pillar blocks — every
  themed road family ships matching support columns.

## Lessons for building
- **Theme converters** (`RoadTechToThemeSnowRoad(X2)`, `RallyCastleRoadToRoadTech`)
  let one track chain Tech, Snow (alpine), and Castle sets; converters clip the
  RoadTech side at anchor+1 like tilt pieces.
- **SnowRoad Tilt2 vocabulary = steep 26.57° banking**: `Tilt2Curve1{Up,Down}
  {Left,Right}` 1-cell banked flicks, `Tilt2Curve2` full-bank 2×2 (2×3×2 cells
  — 3 Y tall), `Tilt2Transition2*(CurveIn)` bank/unbank (also 2×3×2),
  `Tilt2Straight` banked straight. Chain them into climbing banked spirals;
  `SnowRoadSlope2*` climbs 2 Y-steps per cell.
- **Roll item gates onto banks**: a CP gate rolled ±atan(1/2) sits flush on a
  Tilt2 bank (complements S08's pitched-gate-on-Slope2 idiom — item gates can
  match ANY track plane via pitch/roll).
- **Castle-wall bridge**: `RallyCastleRoadStraightXCastleWallPillar` rides a
  castle wall; `RallyCastleRoadSlopeBase` is its on/off ramp; walls self-stack
  with `RallyCastleWall*Pillar` blocks.
- **`RoadTechCurve5`** = 5×5 wide sweeper occupying only the diagonal band —
  corner cells remain usable for scenery/other blocks.
- **Back-to-back converters** make a zero-length splice between two themed
  roads (castle↔platform here) — no plain road cell needed.
- **Drop-step idiom**: an 8-unit ledge drop (platform → road one Y lower) is a
  legitimate route connector at speed; official maps mark it with RoadSign
  items.
- Elevated dead-end START (S07) has a finish twin: finish gate on a
  `TrackWallDeadendRoundPillar` column reached over themed converters.
