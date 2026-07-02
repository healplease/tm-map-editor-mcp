# Summer 2025 - 01  (blocks: 640, items: 575, map 48×40×48)

## Theme / one-line description
Short beach/tropical opener: platform start high on a scenery plateau, tech U-dip,
tilted open-tech road, rally high-dirt S-bend, tech jump onto an elevated road,
wide platform ramp up to a grass plateau, grass descent to open dirt, finish on a
dirt road elevated one step above a decorative pond. Mixed-surface showcase with
zero gameplay items (no boosts/reactors) and no item waypoints — all gates are blocks.

## Waypoints (route order; all BLOCKS)
| # | Type | Name | Pos (x,y,z) | dir | travel dir |
|---|------|------|-------------|-----|------------|
| 0 | Start | `PlatformTechStart` | (36,14,19) | 1 (E) | West (3) |
| 1 | CP | `OpenTechRoadCheckpointSlope2Left` | (32,11,21) | 0 (N) | South (2) |
| 2 | CP | `RoadTechCheckpoint` | (25,12,29) | 0 (N) | South (2) |
| 3 | CP | `OpenDirtRoadCheckpoint` | (17,10,26) | 2 (S) | North (0) |
| F | Finish | `RoadDirtFinish` | (13,10,23) | 1 (E) | West (3) |

**Key finding: every gate's `direction` is the OPPOSITE (+2 mod 4) of the car's
travel direction.** Evidence: start (36,14,19) has track only to its west
(`PlatformTechSlope2End` at (35,13,19), nothing at x≥37) yet dir=1(E); finish
(13,10,23) is entered from (14,10,23) `RoadTechToRoadDirt` traveling west, yet
dir=1(E); CP3 (17,10,26) is entered from (17,10,27) heading north, exits to
(17,10,25), yet dir=2(S). Same rule fits CP1/CP2. This also matches CLAUDE.md's
own example (dir=0 start, track at increasing Z). Gates "face" the oncoming car.

## Route trace (start → finish)
1. **Start plateau, heading West.** `PlatformTechStart` (36,14,19) on a y14
   platform (`DecoPlatformBase` at (36,14,18/20) flank it).
2. **Descent + U-dip (x35→32, z19).** `PlatformTechSlope2End` (35,13,19) drops
   off the platform; then an open-tech valley: `OpenTechZoneEndRightSlope2StraightLeft`
   (34,11,19), `OpenTechZoneStraightSlope2UBottom` (33,10,19) — the U bottom at
   y10 — rising to `OpenTechZoneCurve1OutSlope2DownLeft` (32,11,19). A second
   identical row at z=20 makes the dip 2 cells wide.
3. **Tilted left turn onto CP1 road (x=32, z19→22, y11).** `OpenTechRoadToZoneLeftTilt2Left`
   (32,11,20) rolls the car onto a leftward-tilted road heading South;
   **CP1 `OpenTechRoadCheckpointSlope2Left` (32,11,21) sits mid-tilt** — official
   maps happily put CPs on tilted/sloped road variants (the CP block exists in a
   `Slope2Left` variant precisely for this). Road ends at
   `OpenTechRoadEndSlope2StraightLeft` (32,11,22) spilling into an open zone.
4. **Open-tech zone sweep (x31–33, z23–26, y11).** Freeform zone surface shaped
   by `OpenTechZoneCurve1In/Out` edge pieces at (32,11,25)(32,11,26)(33,11,24)
   (33,11,25); car sweeps south/southwest across it. Zone = drivable terrain
   with no road clips; edge Curve1In/Out blocks just shape the border.
5. **Rally high-dirt S-bend (z27–28, y11).** `RallyRoadDirtHighCurve2` (32,11,27)
   (2×2, x32–33/z27–28) catches the car heading south and turns it West;
   `RallyRoadDirtHighStraight` (31,11,27); `RallyRoadDirtHighCurve2` (29,11,27)
   (x29–30/z27–28) turns it back North onto the z=26 row. High-dirt = dirt road
   with wooden guard rails; used here as a 3-block accent between two tech zones.
6. **Ramp jump up one level (z=26 row, heading West, y11→y12).**
   `RoadTechRampLow` (30,11,26) is the launch lip; `RoadTechSlopeBase`
   (29,11,26) (1×1 footprint but y-size 2: low ends at y11, high end at y12) carries
   the road up; landing on `RoadTechPenalty` (28,12,26) — a road slab with
   penalty (no-shortcut) shoulders — at y12.
7. **Large 90° left (Curve3) into CP2.** `RoadTechCurve3` anchored (25,12,26),
   3×3 footprint covering x25–27/z26–28, entered on its east face at z=26,
   exits south at x=25 → **CP2 `RoadTechCheckpoint` (25,12,29)** →
   `PlatformTechToRoadTech` (25,12,30) → `PlatformTechBase` (25,12,31): road
   converts to open platform surface.
8. **Six-wide platform ramp up to grass plateau (z32→34, y12→14, heading South).**
   Row of `PlatformTechSlope2Start` at (20..25,12,32) (with `DecoPlatformSlope2Start`
   mixed in at x23) climbs to `PlatformTechSlope2End`/`PlatformGrassSlope2End`/
   `DecoPlatformSlope2End` at (18..24,13,33), topping out on a y14 plateau at z34.
   Note the palette trick: drivable `PlatformTech*` cells for the racing line,
   look-alike `DecoPlatform*`/`PlatformGrass*` cells for the flanks.
9. **Plateau west + grass descent north (x18–19, z33→31, y14→y10).** Zone strip
   `OpenTechZoneEndLargeRight/Straight/EndLargeLeft` at (22/21/20,14,34) runs
   West; car turns right and drops down `PlatformGrassSlope2End` (19,13,33),
   `PlatformGrassSlope2Straight` (19,11,32), `DecoPlatformSlope2Start` (18,10,31)
   — a 2-wide grass slope landing on dirt ground at y10 beside a pond.
10. **Open dirt funnel to CP3 (heading North).** Dirt zone pieces
    (`OpenDirtZoneStraightSlope2Start*` at x16/z27–28, `OpenDirtZoneCurve1Out`
    (17,10,28)) funnel onto `OpenDirtRoadToZoneLeft` (17,10,27) →
    **CP3 `OpenDirtRoadCheckpoint` (17,10,26)** → `OpenDirtRoadStraight` (17,10,25).
11. **Curve2 left to finish (heading West, z=23 row, y10).** `OpenDirtRoadCurve2`
    (16,10,23) (2×2, x16–17/z23–24) turns West → `OpenDirtRoadToZoneCenter`
    (15,10,23) → `RoadTechToRoadDirt` (14,10,23) → **Finish `RoadDirtFinish`
    (13,10,23)**, which sits directly on `WaterBaseDirt` cells (13,9,22..24):
    the finish road floats one Y-step above water, with a decorative
    `WaterRampZone` pond at x10–12/z22–24 as the run-off backdrop.

Surface order: platform → open-tech (tilted) → dirt(rally) → tech → platform →
grass → open-dirt → dirt. One jump (step 6). No banked wall-ride; tilt via
`Tilt2Left` open-road variants.

## Block families histogram (640 total; substring counts, some overlap)
- Deco* 451 — of which **`DecoWallBasePillar` 319** (support-column flood, ignore)
- Structure* 68 (scaffold under elevated scenery), Stand* 11, Canopy* 6
- Platform* 66 (route ramps + `DecoPlatformBase` plateau fill)
- Water* 31 (two decorative ponds outlined by `WaterDirtRampRoad*` /
  `WaterGrassRampRoad*` shore blocks + `WaterRampZone*` island; not driven)
- OpenTech* 18, OpenDirt* 10, RoadTech* 7, RoadDirt* 5 (3 of them Rally high-dirt)

## Gameplay items
None. 0 boost/reactor/effect items; 0 item waypoints.

## Scenery patterns
- 575 items, all decorative: **275 `*Tree*` (palms, e.g. `PalmTreeMedium`),
  42 `Flag16m`-style flags**, rest small props. Palms cluster on plateau edges
  and pond shores.
- Elevated plateaus are built as `DecoPlatformBase` tops standing on stacked
  `DecoWallBasePillar` columns (319 of them) + `Structure*` scaffolds.
- Ponds: ring of Water*RampRoad "shore" blocks around `WaterBase*` at y9;
  finish line placed one step above the water for a scenic run-off.
- Item-Y calibration point: `PalmTreeMedium` at game y=34 stands on the zone
  block at grid (24,12,30) → block_y = floor(34/8)+8 = 12 ✓ (confirms protocol
  hypothesis; terrain items can sit 1–3 game units above nominal surface).

## Lessons for building
- Gate blocks (start/CP/finish) are placed with `direction` opposite to travel;
  travel = (dir+2)%4. Applies to asymmetric slope blocks too (a `RoadTechSlopeBase`
  dir=1 here has its high end to the West).
- Checkpoints exist as sloped/tilted variants (`...CheckpointSlope2Left`) so a CP
  can sit mid-transition; don't flatten the track just for a CP.
- Mixed families chain freely via transition blocks: `PlatformTechToRoadTech`,
  `RoadTechToRoadDirt`, `OpenDirtRoadToZoneLeft/Center` — every surface change on
  this map is one dedicated 1-cell transition block.
- "Zone" blocks (OpenTech/OpenDirt Zone*) are freeform driving surface; roads
  hand over to them with `RoadEnd*`/`RoadToZone*` caps and Curve1In/Out pieces
  only shape the zone border.
- A one-level (8-unit) hop reads as: `RampLow` lip → `SlopeBase` (y-size 2)
  → landing road at y+1 — 3 cells total.
- Wide ramps mix drivable `PlatformTech*` cells in the racing line with matching
  `DecoPlatform*`/`PlatformGrass*` look-alikes on the flanks (build 6-wide, only
  2–3 cells need to be the Tech variant).
- Multi-cell anchors observed: `RoadTechCurve3` 3×3 anchored at its min-corner
  (25,26) covering x25–27/z26–28; `RallyRoadDirtHighCurve2` and
  `OpenDirtRoadCurve2` 2×2 likewise min-corner anchored.
