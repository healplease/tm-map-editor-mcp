# Summer 2025 - 11  (blocks: 2646, items: 4085, map 48×40×48)

## Theme / one-line description
Compact anniversary "mountain garden": the whole track wraps around one
sculpted DecoWall/DecoHill massif (peak deco slopes reach y27) inside
x17–37 / z18–35. Mixed-surface (dirt → grass → tech → plastic → dirt),
tilt/banked lanes, diagonal roads, wall-crest riding, a jump ONTO a
quarter-pipe wall, and a ramp-jump uphill finish next to a waterfall.
Start and finish are stacked 2 cells apart (x35, z18 vs z20).

## Waypoints (route order)
| # | kind | name | pos | dir | travel |
|---|------|------|-----|-----|--------|
| S | block | RoadDirtStart | (35,15,18) | d0 | South |
| 1 | block | PlatformGrassCheckpoint | (30,15,21) | d1 | West |
| 2 | block | RoadTechCheckpoint | (29,12,26) | d0 | South |
| 3 | block | PlatformTechCheckpoint | (23,15,29) | d1 | West |
| 4 | item | GateCheckpointLeft32m | (19,13,27) y_game=42→block y13 | yaw +π/2 | East (yaw sign does NOT encode travel; gates trigger both ways) |
| 5 | block | RoadDirtCheckpoint | (25,12,29) | d0 | South |
| 6 | block | PlatformDirtCheckpoint | (34,9,30) | d2 | North |
| F | block | RoadDirtFinish | (35,13,20) | d2 | North |

All 7 block gates obey travel=(dir+2)%4. No phantom waypoints.

## Route trace
1. **Start → grass shelf (CP1).** `RoadDirtStart` (35,15,18) d0 south →
   S-jog west with paired `RoadDirtCurve1` (35,15,19) d1 + (34,15,19) d3 →
   `RoadTechToRoadDirt` (34,15,20) d2 (theme converter) →
   `RoadTechTiltTransition2UpLeftCurveIn` (33,15,21) d2 banks the car into a
   left curve → westbound at y15 over `PlatformGrassBase/SlopeBase` (32,15,21–22)
   → **CP1** `PlatformGrassCheckpoint` (30,15,21) d1.
2. **Grass tilt-down to the y12 shelf (CP2).**
   `PlatformGrassTiltTransition2DownRight` (28,13,21) d3 (drops off the bank),
   `PlatformGrassSlope2Straight` (27,13,21) d2 + `Slope2Start` (27,12,22) d2 —
   turns south and descends onto the y12 `DecoPlatformDirtBase` shelf
   (x21–27, z23–27; deco terrain used as the roadbed, as in S08). Crosses to
   diagonal tech: `PlatformTechToRoadTechDiagLeft` (27,12,24) d0 +
   `RoadTechDiagLeftStartCurve1Out` (27,12,25) d0 → `RoadTechCurve1`
   (29,12,25) d0 → **CP2** `RoadTechCheckpoint` (29,12,26) d0 southbound.
3. **Ramp-jump ONTO a quarter-pipe (CP3).** `RoadTechRampMed` (29,12,27) d0 —
   jump south; landing is `PlatformPlasticSlope2Straight` (29,13,28) d0 feeding
   `PlatformPlasticSlope2LoopStart` ×4 (x26–29, y15, z29) d0 — a quarter-pipe
   wall standing ON a slope (paired with `DecoWallSlope2LoopStartDirt` d1 at the
   same cells: dirt back-face). Car sweeps up the wall, exits WEST along the
   crest through `DecoWallLoopEnd1x2CenterDirt` (25,13,29) d1 (wall-top→flat
   transfer) and `PlatformTechTiltTransition2UpRight` (24,15,29) d3 →
   **CP3** `PlatformTechCheckpoint` (23,15,29) d1 westbound on the crest lane.
4. **Banked tech lane and descent (CP4).** `PlatformTechToRoadTech` (22,15,30)
   d1 → banked westbound lane `RoadTechTiltTransition2DownLeft` (20,14,30) d3,
   `RoadTechTiltStraight` (19,14,30) d3, `RoadTechTiltCurve1DownRight`
   (18,14,30) d2 — banked right-hander to NORTH while descending →
   `RoadTechSlopeStart2x1` (18,13,28) d0 → `PlatformTechToRoadTech` (18,13,27)
   d0 into a y13 pocket; `PlatformTechCurve2In` (19,13,26) d1 turns EAST;
   **CP4** item gate at cell (19,13,27). NOTE: the gate's yaw (+π/2) faces
   opposite the actual eastbound travel — with map 10's CP row this proves item
   gate yaw sign is not a travel indicator (axis only).
5. **Diagonal dirt lane east, banked chicane south (CP5).** Diagonal kit:
   `PlatformTechToRoadTechDiagLeft` (20,13,25) d3 →
   `RoadTechToRoadDirtDiagLeftStraightX2` (21,13,24) d3 (diagonal theme
   converter!) → `RoadDirtDiagLeftStartStraightX2` (23,13,24) d3 →
   `RoadDirtTiltTransition2UpLeftCurveIn` (25,13,24) d1 banks into a right
   sweep → `RoadDirtTiltStraight` (26,13,26) d2 southbound banked →
   `RoadDirtTiltTransition2Up1RightChicane` (25,12,27) d0 (banked chicane that
   also drops 1 Y) → **CP5** `RoadDirtCheckpoint` (25,12,29) d0 →
   `RoadTechToRoadDirt` (25,12,30) d2 + `PlatformTechToRoadTech` (25,12,31) d2
   (double converter splice dirt→tech).
6. **Side-loop wall transfer and descent (CP6).** `PlatformTechBase`
   (25–26,12,32) → row of `Platform{Tech,Plastic}LoopStart1x2Side(Sponsors)`
   (x25–29, y12, z33) d2: southbound car sweeps up the 2-high side-loop and is
   transferred EAST along the wall crest; past the gap at x30
   (`DecoPlatformDirtSlope2End` (30,10,33)) it drops onto
   `PlatformTechSlope2LoopStart` ×4 (x31–34, y10, z33) d0 — the same
   quarter-pipe-on-slope piece used as a DOWN transition — descending north via
   `PlatformTechSlope2Start` (33–34,9,32) to the ground floor y9 →
   `PlatformTechBase` (33–34,9,31) → **CP6** `PlatformDirtCheckpoint`
   (34,9,30) d2 northbound.
7. **Ground run, ramp jump, uphill FINISH.** `OpenDirtRoadEnd` (34,9,29) d0 +
   `OpenDirtRoadCurve1` pair (34/35,9,28) jog the lane east to x35; north over
   DecoHillDirt ground trim past the pond (`PlatformWaterRampBase` strip
   x29–34, z24–25, y9) → `RoadTechRampLow` (35,9,25) d2 launches the car onto
   the dirt upslope column x35: `RoadDirtSlopeStraight` z24 y9 → z23 y10 →
   z22 y11 → `RoadDirtNarrowSlopeCenter` (35,12,21) → **FINISH**
   `RoadDirtFinish` (35,13,20) d2 — a jump-then-climb finale directly behind
   the start gate.

## Block families histogram (2646 total)
- Deco* 2299 (DecoWall pillar massif + DecoHillDirt slopes; DecoPlatform 102;
  deco peak at y27: DecoPlatformDirtSlope2 stairway x26–29, z11–16, y18–27)
- Platform (true) ~51: PlatformTech 20, PlatformPlastic 8 (LoopStart1x2Side +
  Slope2LoopStart), PlatformGrass 7, PlatformDirt 1 (CP), PlatformWater 12
- RoadTech 18 / RoadDirt 16 (7 blocks are converters counted in both)
- Water* (canal/waterfall): WaterDirtStraight, WaterDirtStraightToWaterWall,
  WaterWallPillar column at x30, z26–30, y10–12; WaterDirtDeadEndCorner
- Structure ~small (StructureBase/SupportCross tower at x33 z26),
  TechnicsScreen4x1Straight (34,12,32) embedded video screen
- OpenDirtRoad 3 (ground jog at the finish approach)

## Gameplay items / speed elements
None. No Special turbo blocks, no boost/reactor items. Speed comes from
gravity: two ramp jumps (`RoadTechRampMed` into the quarter-pipe,
`RoadTechRampLow` into the finish climb).

## Scenery patterns
- Items 4085: 2559 `Summer` grass tufts (many on the y12 plateau, y_game 98 =
  deco tops), 1366 `TM5TH\...` anniversary customs (AnniversaryText panels,
  glitter).
- **Waterfall idiom**: an elevated water canal (`WaterDirtStraight` at y12)
  ends in `WaterDirtStraightToWaterWall` + stacked `WaterWallPillar` = a
  waterfall column feeding a ground pond (`PlatformWaterRampBase` strip).
- Sculpted mound: ring of `DecoHillDirtSlope2Curve1Out/StraightX2` around
  DecoWall pillar cores (x31–34, z34–35) — reusable "hill ring" recipe.
- `TechnicsScreen4x1Straight` set into a slope face as a billboard.

## Lessons for building
- **Jump onto a quarter-pipe**: RampMed → land on `...Slope2Straight` feeding
  `<Surface>Slope2LoopStart` (quarter-pipe standing on a Slope2) → exit along
  the wall crest via `DecoWallLoopEnd1x2Center*` — converts a jump into an
  elevated 90°-turned lane.
- **`LoopStart1x2Side` rows transfer a car one level up AND sideways** along a
  wall; usable in sequence with a drop onto `Slope2LoopStart` as a descent.
- **Diagonal lanes have full theme support**: `...DiagLeftStartStraightX2`,
  `RoadTechToRoadDirtDiagLeftStraightX2` (diagonal theme converter),
  `PlatformTechToRoadTechDiagLeft` — a 45° lane can change surface mid-run.
- **Banked chicane piece** `RoadDirtTiltTransition2Up1RightChicane` both
  un-banks and shifts the lane one cell while dropping 1 Y.
- Start/finish stacked 2 cells apart (finish 2 Y below start) makes a compact
  "come back home" layout; finish approached by ramp-jump + 4-cell slope climb.
- Item gate yaw SIGN is meaningless for travel direction (gates fire both
  ways): map 10 CP3 yaw≈0 vs CP4 yaw≈π both crossed northbound; here CP4
  yaw=+π/2 crossed eastbound. Only the axis (yaw mod π) matters.
- Mixed plastic/tech `LoopStart1x2SideSponsors` variants carry sponsor decals —
  cosmetic alternation within one wall row.
