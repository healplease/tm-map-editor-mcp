# Summer 2025 - 04  (blocks: 2151, items: 1580, map 48×40×48)

## Theme / one-line description
Plastic-platform stunt map: banked plastic hillside → boosted big-hill climb →
elevated Tech ridge with chicanes on TrackWall pillars → wide slope descent →
turbo into a quarter-pipe wallride → airborne finish through a 3×3 gate wall.

## Waypoints (ordered)
| # | Kind | Name | Pos (x,y,z) | dir | Travel |
|---|------|------|------------|-----|--------|
| S | block | `PlatformPlasticStart` | (39,11,22) | 1 | West (dir+2 rule) |
| CP1 | block | `PlatformPlasticCheckpoint` | (35,12,20) | 1 | West |
| CP2 | block | `PlatformPlasticCheckpointSlope2Right` | (29,10,28) | 1 | West, 26.57° right bank |
| CP3 | block | `RoadTechCheckpoint` | (23,17,29) | 2 | North, on elevated ridge |
| CP4 | ITEM | `GateCheckpointRight32m` | game (672,42,464) → block (21,13,14) | yaw −π/2 | West, 32m-wide gate spanning slope exit |
| F | blocks ×9 | `GateExpandableFinish` | x=12–14, y=12–14, z=18 | 0 | South — 3-wide × 3-tall AIR finish wall |

- find_waypoints returned a phantom `PlatformPlasticFinish` at (-1,0,-1) — discarded
  (confirms the protocol's phantom-waypoint rule).
- Item CP confirms item-Y rule again: grid_y=5 → block_y = 5+8 = 13 ✓.

## Route trace
1. **Start straight (y=11, z=22, travel W):** `PlatformPlasticStart`(39,11,22)d1 →
   `PlatformPlasticBase`(38) → `PlatformPlasticBaseWithHole24m`(37).
2. **Half-step up:** `PlatformPlasticSlopeBase` d2 at (37,11,21),(36,11,21) lifts the
   line one Y (11→12) while shifting to z=20 lane; `PlatformPlasticBase`(36,12,20) →
   **CP1** `PlatformPlasticCheckpoint`(35,12,20)d1.
3. **Platform→Road conversion + turn S:** `PlatformTechToRoadTech`(34,12,20)d1
   converts surface, `RoadTechCurve2`(32,12,20)d3 (2×2, x=32–33/z=20–21) turns
   W-travel into S-travel, `RoadTechStraight`(32,12,22)d2, then
   `PlatformPlasticToRoadTech`(32,12,23)d2 converts back to plastic.
4. **Tilted drop:** `PlatformPlasticTiltTransition2DownLeft`(32,10,24)d2 (1×3×2,
   z=24–25) drops deck y12→y10 while rolling the car left.
5. **Sloped curve + banked CP:** `PlatformPlasticSlope2Curve3In`(30,10,26)d1
   (3×3×3; open faces at d1 = east & south) receives S-travel at x=32 and bends it
   to W-travel along z=28. **CP2** `PlatformPlasticCheckpointSlope2Right`(29,10,28)d1 —
   block_info shows spawn roll=26.565°, i.e. the whole section is a 2:1 lateral bank.
6. **Boosted climb S up the big hill:** cross-slope `PlatformPlasticSlope2Straight`
   (27–28,10,28)d0 feeds steep `PlatformPlasticSlope2End2`(27,12,29)+(28,12,29)d0
   (each 1×3×2, rising S). TWO ITEM boosts `GateSpecial24mBoost` sit exactly on those
   cells (game y=38.5 → block y=12, yaw=±π i.e. facing along travel, pitch −0.061 to
   hug the slope). Top run-out `PlatformPlasticBase` row (25–28,14,31) passes through a
   **4-wide × 4-tall `GateExpandableSpecialReset` wall** at z=31 (y=14–17) that clears
   the boost effect, then the hill continues up: `DecoPlatformSlope2Start` z=32 (y14) →
   `PlatformPlastic/DecoPlatformSlope2Straight` z=33 (y15) → z=34 (y17). 2 Y-steps per
   cell = the standard Slope2 26.57° grade.
7. **Right-hand exit off the hill face:** `PlatformPlasticSlope2Curve2In`(23,15,32)d2 +
   `DecoPlatformCurve3In`(23,17,32)d2 turn the climb into N-travel along x=23;
   `PlatformPlasticTiltTransition2DownRight`(23,15,30)d2 un-banks onto the flat ridge
   deck at y=17.
8. **Elevated ridge road (y=17, x=23–24, z=29→20, travel N):** **CP3**
   `RoadTechCheckpoint`(23,17,29)d2 → `RoadTechChicaneX2Right`(23,17,27)d2 (shifts
   lane to x=24) → `RoadTechNarrowSide`(24,17,26)d0 → `RoadTechStraight`(24,17,25)d2 →
   `RoadTechNarrowSide`(24,17,24)d2 → `RoadTechChicaneX2Left`(23,17,22)d2 (shifts
   back to x=23) → `RoadTechTiltTransition2DownRight`(23,16,20)d0 (z=20–21) rolls the
   road into the descent. The whole ridge stands on **TrackWall pillar stacks whose
   shape matches the road above**: `TrackWallStraightPillar`, `TrackWallChicaneX2Left/
   RightPillar` columns y=9–16 directly under each road cell.
9. **Wide slope descent W (y17→13):** 3-wide `PlatformPlasticSlope2End2` d3 at
   (23,15,16/17/18) (top, high edge east against the ridge) → 5-wide
   `PlatformPlasticSlope2Start2` d3 at (21,13,14…18) (bottom run-out). At the foot,
   **CP4** item `GateCheckpointRight32m` spans the 32m exit at (21,13,14), yaw −π/2.
10. **Turbo + wallride finish:** `PlatformPlasticSpecialTurbo`(20,13,14)d1 (BLOCK
    turbo, right on the racing line) → 4-wide `PlatformPlasticLoopStart`(17–20,13,13)d2
    quarter-pipe throws the car up the vertical wall (`PlatformPlasticWallStraight`
    stack at x=17–19, y=17–19, z=13) → `PlatformPlasticWallCurve3x4`(14,16,13)d3 bends
    the wallride from W-travel to S-travel → car flies off through the floating
    **3×3 `GateExpandableFinish` wall at (12–14, 12–14, 18)** — an air finish.

## Block families histogram
- Total 2151. Deco* 1915 (of which `DecoWallBasePillar` 1627 — canyon/terrace shell).
- Platform* 146 (44 PlatformPlastic driving line + ~100 DecoPlatform/DecoPlatformDirt
  terrain shaping around the hill).
- RoadTech 11, TrackWall 38 (all pillar supports + 1 `TrackWallCurve2`),
  Gate 25 (9 finish + 16 reset), Special 17 (16 reset gates + 1 plastic turbo),
  Structure 14.

## Gameplay items / speed elements
- 2× item `GateSpecial24mBoost` on the steep `Slope2End2` cells (27–28,12,29),
  pitch-matched to the slope — boosts the car up the big hill.
- Block `PlatformPlasticSpecialTurbo` (20,13,14) immediately before the loop entry.
- 16× `GateExpandableSpecialReset` wall (25–28, 14–17, z=31) cancels boost after the
  climb — official maps *bracket* a boost section with a reset wall.

## Scenery patterns
- 1627 `DecoWallBasePillar` + DecoWall tops: terraced canyon walls framing the route.
- DecoPlatform/DecoPlatformDirt blocks widen every drivable slope so the visible hill
  is much wider than the racing line (e.g. hill lanes x=25–28 drivable, Deco copies
  at x=25–28 alongside plastic at x=26–27 wait — plastic lanes x=25–26, Deco x=27–28).
- Items: 870 `Summer*` cluster props, 652 `*Tree*` (468 `Spring*` trees) — seasonal
  props dominate the 1580 items.

## Lessons for building
- `GateExpandable*` blocks tile into arbitrary N-wide × M-tall walls (finish 3×3 in
  the air, reset 4×4 across a hill) — that's how official maps make wide/air gates.
- Boost can be an ITEM (`GateSpecial24mBoost`) laid on a slope with matching pitch;
  turbo can be a BLOCK (`PlatformPlasticSpecialTurbo`). Check both forms.
- Boost + `GateExpandableSpecialReset` wall = controlled speed section (grant then
  revoke the effect).
- Elevated roads are supported by `TrackWall*Pillar` stacks whose profile matches the
  road piece above (Straight/ChicaneX2Left/ChicaneX2Right/Curve2 variants exist).
- Wallride idiom: `...LoopStart` (quarter-pipe, entered from its open face) →
  `...WallStraight` stack → `...WallCurve3x4` to steer while on the wall → jump off.
- Wide slopes are built by placing the same Slope2 piece N times side-by-side
  (5-wide `Slope2Start2` row); `Slope2End2/Start2` are 2-cell steep caps, plain
  `Slope2Straight` rises 2 Y per cell (26.57°, matches roll of banked CP variants).
- `PlatformTechToRoadTech` / `PlatformPlasticToRoadTech` are the surface converters
  used at every platform↔road boundary (1-cell, direction = road side).
- Lateral bank variants (`...Slope2Right/Left`, `TiltTransition2Down{Left,Right}`)
  carry 26.565° roll; TiltTransition2 pieces are 1×3×2 and change deck height by 2.
