# Summer 2025 - 03  (blocks: 1050, items: 750, map 48×40×48)

## Theme / one-line description
Grass-terrace waterfall park: platform-tech start beside an ELEVATED pond with a
cascading waterfall, a side-slope traverse and steep grass drop, a grass-berm
180 with the CP mid-bank, then a flat grass arena walled with quarter-pipe
(LoopStart) pieces and a half-pipe channel to the finish. All-platform map:
zero conventional road straights (only 2 RoadTech curve blocks total).

## Waypoints (route order; all BLOCKS, no item waypoints)
| # | Type | Name | Pos (x,y,z) | dir | travel dir |
|---|------|------|-------------|-----|------------|
| 0 | Start | `PlatformTechStart` | (17,15,20) | 3 (W) | East (1) |
| 1 | CP | `PlatformTechCheckpointSlope2Right` | (23,15,22) | 0 (N) | South (2) |
| 2 | CP | `PlatformGrassCheckpointSlope2Left` | (14,12,29) | 0 (N) | South (2) |
| 3 | CP | `PlatformTechCheckpoint` | (20,11,30) | 3 (W) | East (1) |
| 4 | CP | `PlatformGrassCheckpoint` | (31,11,28) | 2 (S) | North (0) |
| F | Finish | `PlatformGrassFinish` | (36,11,23) | 3 (W) | East (1) |

Direction-flip rule (travel = dir+2 mod 4) holds on all 6 gates again.
**PITFALL:** find_waypoints also returned a phantom `PlatformTechFinish` at
(-1,0,-1) — an out-of-bounds ghost entry (likely an off-grid/free block or
plugin artifact). Filter out negative coordinates from waypoint results.

## Route trace (start → finish)
1. **Start pad by the waterfall (heading East, y15).** `PlatformTechStart`
   (17,15,20). Directly SW at (15..17,14,21..23) sits an elevated pond —
   `WaterGrassZoneStraight/Curve1Out` shore ring around `WaterBase` (16,14,22) —
   which spills over `WaterWall` (17,13,22) and `WaterWallPillar` stacks
   (17/18,9..13,22..23) into terraced pools below: y13 pool (19..22,13,22),
   y12 pool (21,12,24..27), ground pools y9 at (20..25,9,28..34) and
   (30..32,9,32..35). Waterfall = WaterWall face + stacked WaterWallPillar.
2. **Grass shoulder East (y14, z20–21).** Car drops one step onto an
   OpenGrass zone strip: `OpenTechZoneStraightSlopeBaseLeft` (18,14,20),
   `OpenGrassZoneEnd*/Straight` (19..22,14,20..21), rising via
   `OpenGrassZoneStraightSlope2StartRight` (22,14,21) and
   `PlatformGrassSlope2Straight` (23,15,21) into CP1.
3. **CP1 on a right side-slope, turn South.** `PlatformTechCheckpointSlope2Right`
   (23,15,22) — checkpoint block embedded in a laterally sloped platform face.
   The traverse continues south as a 2-wide hillside: `PlatformTechSlope2Straight`
   (23,15,23..25) upper lane + `PlatformTechSlope2Start` (22,14,23..26) lower lip.
4. **Steep westward grass plunge (y13→y9, rows z24–27).**
   `PlatformGrassSlope2End2` (19,11,24..27) dir3 (steep 2-cells-long, −2Y/cell)
   into `PlatformGrassSlope2Start2` (17,9,24..27) + `PlatformGrassSlope2Start`
   (16,9,26..27): a 4-row-wide grass face dumping the car to ground level y9
   facing West, straight at a grass berm.
5. **Berm 180-left with CP2 mid-bank.** The berm is a stacked lateral slope:
   `PlatformGrassSlope2Start` (16,9,26/27) → `PlatformGrassSlope2Straight`
   (15,10,27/28) → upper bank (14,12,26..28) with
   `OpenGrassZoneCurve1OutSlope2DownLeft` (14,12,26) and
   `OpenGrassZoneEndLeftSlope2StraightUp` (14,12,27) shaping the entry. The car
   carves up the bank turning left (west→south); **CP2
   `PlatformGrassCheckpointSlope2Left` (14,12,29) sits ON the bank**; then
   `PlatformGrassSlope2Curve3In` (14,12,30) — a 3×3 sloped inside-curve —
   sweeps left again (south→east) and sheds height via `PlatformGrassSlope2Straight`
   (17/18,12,32) and `PlatformGrassSlope2Start` (17..19,11,31) onto flat
   `PlatformGrassBase` (18/19,11,30). `WaterGrassRampRoadStraight` (15..17,9,29..30)
   pools lie at the berm's foot (splash hazard framing).
6. **Flat tech link East (y11).** **CP3 `PlatformTechCheckpoint` (20,11,30)** →
   `PlatformTechToRoadTech` (21,11,30) → `RoadTechCurve3` (22,11,30) (3×3,
   x22–24/z30–32; enters west face from (21,30), exits south at (24,32)) →
   `RoadTechCurve1` (24,11,33) 1×1 tight curve, south→east. The only two Road
   blocks driven on the whole map.
7. **Quarter-pipe arena (y11).** East into a grass court over the water pools:
   floor `OpenGrassZone*` (25..28,11,33..34), walls of
   `PlatformGrassLoopStart1x2Side` — quarter-pipe wall segments 1 wide × 2 high —
   south wall (25..29,11,35) dir2, guided by `PlatformGrassLoopStart1x2Curve3In`
   (30,11,33) into a **half-pipe channel at x=31**: west wall x30 (z25..28,
   dir3) facing east wall x32 (z29..32, dir1), floor zone pieces (31,11,26..31).
   **CP4 `PlatformGrassCheckpoint` (31,11,28)** mid-channel, traveling North.
8. **Right-hand wall exit to finish.** At the channel's north end the wall bends
   with `PlatformGrassLoopStart1x2Curve2In` (30,11,23), side pieces
   (32..34,11,23) dir0 / (34,11,22) dir2 and outside corners
   `PlatformGrassLoopStart1x2Curve0OutFull` (35,11,22)+(35,11,23) wrap the car
   right (north→east) into **Finish `PlatformGrassFinish` (36,11,23)**.

Surfaces: platform tech ↔ platform grass ↔ open grass zone throughout; water is
scenery/hazard only. Elevation entirely via Slope2/Slope2*2 platform faces and
banks; the "banking" here is riding lateral Slope2 faces and LoopStart quarter
pipes rather than dedicated banked-road blocks. No jumps.

## Block families histogram (1050 total; substring counts, overlaps exist)
- Deco* 784 — DecoWall* 689 (again mostly stacked `DecoWallBasePillar`
  terrace/cliff fill), DecoPlatform* 49
- Water* 77 (elevated pond + waterfall pillars + terraced/ground pools)
- Structure* 71, PlatformGrass* 48, PlatformTech* 15, Open* 18 (grass zone)
- Road* 7 (2 driven curves + 4 WaterGrassRampRoad shore pieces + 1 transition)

## Gameplay items
None (no boosts/effects; no item waypoints).

## Scenery patterns
- 750 items: **`Spring*` 617** — seasonal foliage cluster items, including
  `SpringPalmTree` ×254 (note: Summer map 02 used items named `Summer`; the
  seasonal item-set prefix varies per map even within one campaign) —
  plus `Flag16m` ×31. No cactus/rock items.
- Signature set piece: multi-level water cascade (elevated `WaterBase` pond →
  `WaterWall` lip → stacked `WaterWallPillar` waterfall columns → terraced
  pools every few Y-steps → ground pools under the arena).
- Item-Y evidence: `Flag16m` at game (710,27,990) = grid (22,·,30) stands on
  the y11 curve block at (22,11,30): floor(27/8)+8 = 11 ✓.

## Lessons for building
- Quarter-pipe arenas: `PlatformGrassLoopStart1x2Side` walls (1 wide, 2 high)
  ring a flat zone floor; `...Curve2In/Curve3In` bend the wall inward,
  `...Curve0OutFull` makes an outside corner — two facing rows = half-pipe
  corridor you can put a CP inside.
- Berm/wall-ride on natural terrain = stack lateral `Slope2Start` →
  `Slope2Straight` rows at increasing Y one X-column apart; crown it with
  `OpenGrassZone...Slope2...` edge pieces; CPs have Slope2Left/Right variants
  to sit mid-bank.
- Waterfall recipe: elevated `WaterBase`+shore ring, `WaterWall` on the spill
  edge, `WaterWallPillar` stacked each Y down to the lower pool; repeat for
  terraces.
- A "platform map" can use Road blocks purely as curve connectors
  (`RoadTechCurve3` + `RoadTechCurve1`) between platform sections via
  `PlatformTechToRoadTech`.
- find_waypoints can return phantom out-of-bounds entries (negative coords) —
  sanitize before counting gates.
- Steep wide descents duplicate the same Slope2 piece across 3–4 parallel
  rows/columns so the whole face is drivable, not just a 1-block lane.
