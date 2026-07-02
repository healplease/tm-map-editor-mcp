# Summer 2025 - 05  (blocks: 926, items: 3316, map 48×40×48)

## Theme / one-line description
TM 5th-anniversary stadium-show map (2979 of 3316 items are custom `TM5TH_Assets`
presents/balloons): short multi-surface lap — Bump start, vertical wall transfer to
an upper Tech/Open road, banked dirt descent, plastic wallride U-turn, then a drop
into a sunken water-ramp trench whose finish is a 1-wide × 6-tall gate column.
Track occupies only z≈20–35; everything south of z=35 is completely empty.

## Waypoints (ordered)
| # | Kind | Name | Pos | dir | Travel |
|---|------|------|-----|-----|--------|
| S | block | `RoadBumpStart` | (32,13,25) | 1 | West |
| CP1 | block | `RoadBumpCheckpoint` | (27,12,24) | 2 | North |
| CP2 | ITEMS ×2 | `GateCheckpointRight16m`+`GateCheckpointLeft16m` | game (832/843,50,722/733) → block (26,14,22) | yaw **−45°** | Diagonal airborne gate over the wall-transfer corner (two 16m halves = one wide gate) |
| CP3 | block | `RoadTechCheckpoint` | (18,15,24) | 0 | South |
| CP4 | block | `RoadDirtCheckpoint` | (27,12,29) | 3 | East |
| F | blocks ×9 | `GateExpandableFinish` | column (22, 9–14, 31) + wings (22, 13–14, 30) and (22, 13–14, 32) | 3 | **West** (see contradiction note below) |

## Route trace
1. **Bump start, travel W (z=25):** `RoadBumpStart`(32,13,25)d1 →
   `RoadBumpSlopeBase`(31,12,25)d3 drops y13→12 → `RoadBumpChicaneX2Left`
   (29,12,25)d1 shifts the lane one cell south → `RoadBumpCurve2`(27,12,25)d2
   (2×2) turns W→N → **CP1** `RoadBumpCheckpoint`(27,12,24)d2.
2. **Surface converters N:** `RoadTechToRoadBump`(27,12,23)d0 →
   `PlatformTechToRoadTech`(27,12,22)d0 — two converters back-to-back
   (bump→tech→platform) in two cells.
3. **Vertical wall transfer (deck y12 → deck y14):** the corridor dead-ends into
   `PlatformTechLoopStart1x2Side`(27,12,21)d0 with a second one at (26,14,21) and
   `PlatformTechWallStraightSponsors(Top)` panels above (y16–17): a quarter-pipe wall
   that throws the car up-left onto the upper deck. **CP2** = the diagonal item-gate
   pair at (26,14,22), yaw −45°, catching the car mid-air. (Item-Y rule again:
   grid_y 6 → block y 14 ✓.)
4. **Upper OpenTech road W (z=23):** `OpenTechRoadToZoneRight`(25,14,23)d1 →
   `OpenTechRoadStraight`(24,14,23)d1 → `OpenTechRoadSlope2Base`(23,14,23)d1 climbs
   to y16 → `OpenTechRoadStraight`(22/21,16,23)d3 → `RoadTechSlopeBase2x1`
   (19,15,23)d3 (2×1, drops back to y15) → `RoadTechCurve1`(18,15,23)d3 turns W→S.
5. **South run + banked dirt corner:** **CP3** `RoadTechCheckpoint`(18,15,24)d0 →
   `RoadTechStraight`(18,15,25)d2 → `RoadTechToRoadDirt`(18,15,26)d0 →
   `RoadDirtStraight`(18,15,27)d2 → `RoadDirtTiltTransition2UpRightCurveIn`
   (18,15,28)d2 (2×2×2 banked corner: connects the x=18 column to the z=29 row,
   i.e. S-travel → E-travel while banking up-right) →
   `RoadDirtTiltTransition2DownLeft`(20,15,29)d3 un-banks.
6. **Dirt descent E (z=29, y15→12):** `RoadDirtSlopeBase2`(22,14,29)d1 →
   `RoadDirtSlopeEnd2x1`(23,13,29)d1 → `RoadDirtSlopeStart2x1`(25,12,29)d1 →
   **CP4** `RoadDirtCheckpoint`(27,12,29)d3 (travel E per gate rule ✓).
7. **Plastic wallride U-turn:** `RoadTechToRoadDirt`(28,12,29)d1 →
   `PlatformPlasticToRoadTech`(29,12,29)d1 onto a 3×3 plastic deck (29–31, 12,
   29–31) ringed with `PlatformPlasticWallStraight` pieces and cornered by
   `PlatformPlasticWallCurve1`(31,12,29) / `PlatformPlasticWallCurve2`(30,12,30):
   the car rides the walls through a 180° right-hand U-turn (enter E on z=29 row,
   exit W on z=31 row).
8. **Canopy ramp into the water trench:** exiting west on z=31 the deck ends at
   `CanopyEndSlopeBaseStraight`(28,12,31)d1 — a canopy end-slope used as a DRIVABLE
   down-ramp — dropping the car into a sunken 1-cell-wide channel of
   `PlatformWaterRampBase` (x=20–27, y=9, z=31) flanked by `StandStraightOnDecoWall`
   walls at z=30/32 and roofed at its east end by more CanopyEndSlopeBase pieces.
9. **Finish:** the car runs WEST along the wet trench through the
   **`GateExpandableFinish` column at x=22 — 6 blocks tall (y=9–14) plus 2×2 wings
   at z=30/32, y=13–14** (a cross-shaped catcher for both grounded and airborne
   crossings). Runout is 2 cells (x=20–21) ending at a `TechnicsScreen155/2x3`
   video-wall backdrop with `StageTechnicsLightStraight` light rigs overhead.

**Gate-rule CONTRADICTION:** finish dir=3 predicts East travel by the (dir+2) rule,
but the trench is sealed at its west end (walls + screens) and only enterable from
the canopy ramp at the east end — travel is unambiguously WEST (= dir itself).
Expandable gate walls trigger from both sides; do not trust `direction` on Gate*
blocks — derive travel from geometry.

**Unexplained twin leg:** a mirrored dirt leg exists at z=33 (`SlopeStart/End/Base2`
descending E, `RoadDirtTiltTransition2DownRight`(20,15,33)d3,
`RoadDirtTiltTransition2UpLeftCurveIn`(18,15,33)d0, spur `RoadDirtStraight`
(18,15,35)d2 heading south) — but z≥36 contains ZERO blocks and items, so the spur
launches into void. It connects to the bowl area via `CanopyEndSlopeBaseCurveIn`
(28,12,32). Most plausibly a decorative mirror of the z=29 leg / bonus line; it is
not needed to finish. Flagged as unresolved.

## Block families histogram (total 926)
Deco* 531 (mostly `DecoWallBasePillar` fills + `DecoPlatform*` skirts) · Road* 34
(RoadBump 6, RoadTech 10, RoadDirt 17 incl. converters, OpenTechRoad 5) ·
Platform 77 (plastic deck/walls, water-ramp row, sponsor walls, converters) ·
Water 62 (decorative `WaterGrass*`/`WaterBaseIce` infield ponds at y=11–13) ·
TrackWall ~70 (all *Pillar support stacks) · Stand 38 · Gate 10 (9 finish) ·
Structure/Stage/Technics/Canopy = rest. No Special blocks, no boost/turbo anywhere.

## Gameplay items
None (no boost/reactor/turbo items or blocks). Pure driving map.

## Scenery patterns
- 2979/3316 items are CUSTOM embedded items with full paths
  (`TM5TH_Assets_V1\Items\TM5TH\Presents\...`, `TM5TH\Balloons\...`) — anniversary
  presents and balloon clusters; plus 10 `Flag16m`. No seasonal `Summer*`/tree items.
- Stadium-show framing: `TechnicsScreen*` video walls + `StageTechnicsLight*` rigs
  + `StructureSupport/Pillar` scaffold + `Stand*OnDecoWall` grandstand walls around
  the finish trench — a "stage" look instead of natural terrain.
- `TrackWall*Pillar` stacks (matching Curve2/Straight profiles) again used as
  supports under every elevated road cell (same idiom as Summer 04).

## Lessons for building
- Multi-cell transition blocks placed in a map have their open faces rotated by
  (direction+2)%4 relative to get_block_info's dir=0 frame — same "opposite"
  convention as gate travel. Verify connectivity by adjacency, not by the raw dir.
- Diagonal airborne sections can be checkpointed with paired 16m item gates
  (`GateCheckpointLeft16m`+`Right16m`) at 45° yaw — blocks can't do diagonals.
- A finish can be a 1-cell-wide vertical STACK of `GateExpandableFinish` (6 tall,
  plus wings) placed across a narrow channel — catches any crossing height.
- `CanopyEndSlopeBase*` pieces double as drivable ramps between decks 3 Y-steps
  apart (y12 deck → y9 channel).
- `PlatformWaterRampBase` rows make a wet-surface channel at ground y=9; walls
  (`Stand*OnDecoWall`) turn it into a trench the car cannot leave.
- Plastic wall pieces (`WallStraight`/`WallCurve1`/`WallCurve2`) ring a small deck
  to make a compact 180° wallride U-turn — a space-saving alternative to curves.
- `PlatformTechLoopStart1x2Side` at a corridor dead-end is a deck-to-deck vertical
  transfer (quarter-pipe up one level); official maps decorate the wall above it
  with sponsor panels.
- Special campaign maps may be ~90% custom embedded items (full `.Item.Gbx` path
  names) — name histograms must use the custom prefix, not seasonal prefixes.
