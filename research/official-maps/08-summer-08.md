# Summer 2025 - 08  (blocks: 2256, items: 2173, map 48×40×48)

## Theme / one-line description
5th-anniversary mountain-descent map: one long westward fall line at z≈23 down a
DecoWallBasePillar mountain (start y31 → finish y11, 160 game units of drop),
changing surface Tech → open Dirt mountainside → walled ICE U-turn → Grass
Slope2 meadow. A "frozen creek" of platform slope-cascades runs down the valley
as decorated scenery/trap-line. One `GateSpecial32mBoost` right before the ice.
1174 custom `TM5TH\...` anniversary items (Glitter overlays, Presents).

## Waypoints (ordered)
| # | Kind | Name | Pos | dir/yaw | Travel |
|---|------|------|-----|---------|--------|
| S   | block | `PlatformTechStart` | (38,31,23) | 1 | West, on a wall-pillar tower |
| CP1 | block | `OpenTechRoadCheckpoint` | (35,29,26) | 0 | South |
| CP2 | ITEM | `GateCheckpointCenter32mv2` | game (928,138,624) → block (29,25,19) | yaw −90° | West, over the open dirt slope |
| CP3 | block | `RoadIceWithWallCheckpointLeft` | (23,19,32) | 1 | West, walled ice U-turn apex |
| CP4 | ITEM pair | `GateCheckpointRight32m` + `GateCheckpointCenter24m` | game (629,44.6,569/597) → blocks (19,13,17)+(19,13,18) | yaw −90°, **pitch +26.57°** | West, flush ON the grass Slope2 slope |
| F   | block+ITEM | `PlatformGrassFinish` (14,11,23) d1 + `GateFinish32m` at block (14,11,22) | item stored pitch=roll=π | West/South into the meadow |

Also returned: phantom `GateCheckpoint` at (−1,0,−1) — discarded (systematic).
Item-Y rule re-confirmed 4×: e.g. y_game 138 → grid_y 17 → block 25; y_game 44.6
→ grid_y 5 → block 13 (matches `PlatformGrassSlope2Straight` cells).

## Route trace
1. **Start tower (y31):** `PlatformTechStart`(38,31,23)d1 travel W atop a 3-high
   `DecoWallBasePillar` column, flanked by `DecoPlatformBase` aprons. A
   `PlatformTechSlopeBase` cascade (37,30,23)→(36,29,23)→(35,28,23)d3 steps the
   surface down 1 Y per cell westward.
2. **CP1 detour (y29):** at x35-36 the route bends LEFT off the fall line onto an
   OpenTech road: `OpenTechZoneStraightSlopeBaseRight`(36,29,25)d3 +
   `OpenTechRoadToZoneLeft`(35,29,25)d0 feed **CP1**(35,29,26)d0 heading S, then
   `OpenTechRoadToZoneCenter`(35,29,27)d2 exits the zone.
3. **Banked tech descent (y29→26):** `RoadTechCurve1`(35,29,28)d1 turns S→W;
   `RoadTechTiltTransition2DownLeft`(33,28,28)d3 (x33-34) banks and drops;
   `RoadTechTiltCurve2DownRight`(31,27,27)d2 (2×2) banked W→N;
   `RoadTechSlopeStart2x1`(31,26,25)d0 (z25-26, on `TrackWallStraightPillar`
   stacks) descends N and releases the car back onto the mountainside at z24.
4. **Open dirt mountainside (y26→22) — freeform descent:** the car surfs west
   down DRIVABLE Deco terrain: `DecoPlatformDirtBase` plateaus (x31-32, y26,
   z19-24), `DecoPlatformDirtSlopeBase` faces (x30, y25, z19-21),
   `PlatformDirtSlopeBase` lane at z23 ((31,25)→(30,24)→(29,23)→(28,22)),
   `DecoHillDirtSlope2Straight` flanks — multiple parallel lines down one wide
   slope. **CP2**, a 32m item gate at (29,25,19), spans the north lanes;
   `PlatformDirtTiltTransition2DownRight`(27,23,19)d3 is a banked catch at the
   bottom. Everything stands on solid `DecoWallBasePillar` columns.
5. **BOOST → ice (y21→19):** on the ice plateau (x25-27, y21-22,
   `DecoPlatformIceBase` rim) the route turns LEFT (S) at x26, crossing
   **`GateSpecial32mBoost` item at block (26,21,22)** (yaw 180° = crossed
   heading S) immediately before `RoadTechToRoadIce`(26,21,24)d0. Boosted onto
   ice: `RoadIceSlopeEnd2x1`(26,20,25)d2 + `RoadIceSlopeStart2x1`(26,19,27)d2
   drop to y19; `RoadIceToRoadIceWithWallLeft`(26,19,29)d0 raises WALLS.
6. **Walled ice U-turn (y19):** `RoadIceWithWallCurve3`(24,19,30)d1 (3×3) turns
   S→W; **CP3** `RoadIceWithWallCheckpointLeft`(23,19,32)d1 at the apex heading
   W; `RoadIceWithWallCurve3`(20,19,30)d2 turns W→N;
   `RoadIceToRoadIceWithWallRight`(20,19,29)d0 drops the walls. The walls are
   what keeps a boosted, sliding car on the ice through the 180°.
7. **Ice→dirt→grass exit (y19→16):** heading N on x20: `RoadIceSlopeEnd2x1`
   (20,18,27)d0 → `RoadDirtSlopeBase2x1`(20,17,25)d0 (surface change ON the
   slope, on TrackWall pillar stacks) → `PlatformGrassBase`(20,16,23) — this
   cell is the CROSSING with the frozen-creek line (see Scenery).
8. **Banked grass carve into the Slope2 face (y16→11):** `DecoPlatformBase`
   tops (19-20, y16, z22-24) → `PlatformGrassTiltTransition2DownRight`
   (20,14,19)d0 (z19-20) banks the N-travel so the car carves left onto the
   westward `PlatformGrassSlope2Straight` fall line at z18:
   (20,14,18)→(19,12,18)→`PlatformGrassSlope2Start`(18,11,18)d3, with
   `OpenGrassZoneStraightSlope2StraightLeft` (z17) widening the slope. **CP4**:
   two item gates (32m+24m side by side, z17+z18) pitched exactly
   +26.57° = atan(1/2) — the Slope2 gradient — sit flush ON this slope at x19.
9. **Meadow finish (y11):** flat `PlatformGrassBase`(17,11,18) → south lane at
   x15 (`PlatformGrassBase`(15,11,20)+(15,11,21),
   `PlatformGrassSlopeBaseCurve1OutFull`(15,11,22)) → crosses the 32m item
   finish arch at (14-15, y11, z22) heading S → **`PlatformGrassFinish`**
   (14,11,23)d1. (The item gate's stored pitch=π, roll=π composes to a pure
   yaw flip — it renders as a normal upright gate.)

### The "frozen creek" scenery/trap line (z=23)
The fall line the start cascade begins CONTINUES as a decorated creek:
`PlatformIceSlopeBase` chain (25,20,23)→(21,16,23) (a 3-wide ice chute with
`DecoHillIceSlope2Straight` banks), then `PlatformGrassSlopeBase` chain
(19,15,23)→(15,11,23) into the finish meadow. It is physically drivable but
skips CP3/CP4 — it exists as the valley's stream, sprinkled with TM5TH Glitter
overlay items, and reconverges with the route at the crossing cell (20,16,23)
and at the finish.

## Block families histogram (total 2256)
Deco* 1802 (80% — DecoWallBasePillar mountain mass, DecoPlatform[Dirt/Ice]Base
drivable tops, DecoHill*Slope2* slope flanks) · TrackWall* 203 (pillar stacks
under every elevated road piece) · Structure* 166 · Ice-family 40 (PlatformIce
+ DecoPlatformIce + DecoHillIce) · PlatformGrass 16 · RoadIce 9 · Canopy 7 ·
RoadTech 5 · OpenTech 4 · PlatformDirt/Tech slope pieces ~8 · misc rest.
0 `Special` blocks; 0 Water; 0 Gate blocks.

## Gameplay items
- **`GateSpecial32mBoost`** at block (26,21,22), yaw 180°: a 32m boost wall
  crossed heading S right at the ice-section entry — boost INTO ice.
- 5 waypoint items (CP2 32m v2 gate; CP4 pitched 32m+24m pair; 32m finish).
- No reactor/no-engine/slow-mo items.

## Scenery patterns
- Item census (2173): `TM5TH\...` custom anniversary assets 1174 (54%!) — of
  which `Glitter` overlays 863 (sparkles along the creek and cliffs) and
  `Presents` 15 (gift boxes hidden near the finish meadow); `LightCube2m/
  Slope2m(X2)` glow-cube clusters 208 on cliff faces; `Spring`+`SpringTree*`/
  `SpringCherryTree` vegetation 182; remainder standard props.
- The whole mountain is DecoWallBasePillar columns with DecoPlatform*Base caps —
  the same terracing as S02/S07 but here the tops are the racing surface.
- Custom-item lesson from S05 re-confirmed: sample one item name first —
  seasonal-prefix histograms would miss 54% of this map's items.

## Lessons for building
- **Deco terrain is drivable**: official maps race across `DecoPlatform*Base`
  tops and `DecoPlatform*SlopeBase`/`DecoHill*Slope2*` faces as a wide,
  freeform mountainside — multiple parallel lines, no road blocks at all.
- **SlopeBase cascade**: chain `Platform<Surface>SlopeBase` cells 1-down-per-
  1-west for a continuous fall line; swap surface mid-cascade
  (Tech→Dirt→Ice→Grass) to change grip as the run accelerates.
- **Boost-then-ice**: place a boost gate item immediately before an ice section
  entry; contain the resulting slide with `RoadIceWithWall*` pieces
  (`RoadIceToRoadIceWithWallLeft/Right` add/remove walls, `WithWallCurve3` and
  `WithWallCheckpointLeft` keep the U-turn walled).
- **Pitched item gates**: rotate CP gates to pitch = atan(1/2) ≈ 0.4636 rad to
  lie flush on a Slope2 slope; pair `Right32m`+`Center24m` for extra width.
- **Item-gate yaw encodes crossing axis**: yaw 180° ↔ N/S crossing, ±90° ↔ E/W
  (two-sided trigger, so sign is cosmetic). Composed pitch=roll=π equals a yaw
  flip — normalize before reasoning about orientation.
- **Dual finish**: a block finish plus a 32m item finish arch one cell earlier
  gives a wide visual finish over a narrow trigger lane.
- **Scenery trap line**: a decorated, physically drivable creek/chute that
  skips checkpoints — looks like a shortcut, wastes the run. Good design for
  visual storytelling (the route repeatedly crosses its own valley stream).
- CP detour pattern: put mandatory CPs on short loops OFF an otherwise straight
  fall line (OpenTech spur, walled ice U-turn) to shape the racing line.
