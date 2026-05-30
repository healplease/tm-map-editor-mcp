# Water Environment Blocks (135)

These are **water terrain** blocks — open water zones, water ramps, water walls, and water zone transitions.
Distinct from `RoadWater` (a driveable road surface) and `PlatformWater` (a driveable platform).
**These blocks define the water body itself** and surrounding terrain.

---

## Base Water Surfaces

| Block name | Description |
|---|---|
| `WaterBase` | Flat water tile (generic) |
| `WaterBaseDirt` | Water tile with dirt border |
| `WaterBaseIce` | Water tile with ice border |
| `WaterDirtBase` | Water embedded in dirt terrain |
| `WaterGrassBase` | Water embedded in grass terrain |
| `WaterIceBase` | Water embedded in ice terrain |

---

## Water Terrain — Dirt / Grass / Ice Variants

Three parallel families: `WaterDirt*`, `WaterGrass*`, `WaterIce*`.
Each has the same block shapes:

| Suffix | Description |
|---|---|
| `Base` | Flat water zone base |
| `BaseCorner` | Base with corner detail |
| `BaseRound` | Base with rounded edge |
| `Straight` | Straight water channel |
| `Curve` | 90° curved water channel |
| `CornerIn` | Inside corner |
| `CornerOut` | Outside corner |
| `Cross` | 4-way water crossing |
| `CrossCorner` | Cross with corner detail |
| `TShaped` | T-junction water |
| `TShapedCorner` | T-junction with corner |
| `DeadEndCorner` | Closed-end water, corner |
| `DeadEndRound` | Closed-end water, rounded |
| `ZoneStraight` | Wide zone straight |
| `ZoneCurve` | Wide zone curve |
| `StraightToWaterWall` | Transition to WaterWall |
| `ToZoneCenter` | Transition to open zone (centre) |
| `ToZoneLeft` | Transition to open zone (left) |
| `ToZoneRight` | Transition to open zone (right) |
| `ToZoneCenterCorner` | Zone transition with corner |
| `ToZoneLeftCorner/ToZoneRightCorner` | Corner variants |
| `RampRoadStraight` | Ramp rising from water to road |
| `RampRoadCurveIn` | Ramp rising from water, curving in |
| `RampRoadCurveOut` | Ramp rising from water, curving out |

**Examples**:
- `WaterGrassStraight` — straight water channel in grass setting
- `WaterDirtCurve` — curved water channel in dirt setting
- `WaterIceRampRoadStraight` — ramp from ice water up to road

---

## Water Zone Ramps (WaterRamp*)

Ramps that transition from water level up into open zone terrain.

| Block name | Description |
|---|---|
| `WaterRampZoneStraight` | Straight ramp (default terrain) |
| `WaterRampZoneStraightDirt` | Straight ramp (dirt) |
| `WaterRampZoneStraightGrass` | Straight ramp (grass) |
| `WaterRampZoneStraightIce` | Straight ramp (ice) |
| `WaterRampZoneCurveIn` | Curved ramp, inner edge |
| `WaterRampZoneCurveInDirt/Grass/Ice` | Curved ramp variants |
| `WaterRampZoneCurveOut` | Curved ramp, outer edge |
| `WaterRampZoneCurveOutDirt/Grass/Ice` | Curved ramp variants |

---

## Water Walls (WaterWall*)

Decorative vertical walls at the edge of water zones.
Material variants: default, Dirt, Ice, Wood.

| Block name | Description |
|---|---|
| `WaterWall` | Standard water wall panel |
| `WaterWallStraight` | Straight water wall |
| `WaterWallCorner` | Corner water wall |
| `WaterWallCross` | Cross water wall |
| `WaterWallTShaped` | T-shaped water wall |
| `WaterWallDirt` | Dirt variant |
| `WaterWallIce` | Ice variant |
| `WaterWallWood` | Wood variant |
| `WaterWallStraightDirt/Ice/Wood` | Straight variants by material |
| `WaterWallCornerDirt/Ice/Wood` | Corner variants |
| `WaterWallCrossDirt/Ice/Wood` | Cross variants |
| `WaterWallTShapedDirt/Ice/Wood` | T-shape variants |

---

## Water Transitions to Other Terrain

| Block name | Joins to |
|---|---|
| `WaterToDecoPlatformDirt` | → DecoPlatform on dirt |
| `WaterToDecoPlatformGrass` | → DecoPlatform on grass |
| `WaterToDecoPlatformIce` | → DecoPlatform on ice |
| `WaterToOpenDirtRoadStraight` | → OpenDirt road |
| `WaterToOpenGrassRoadStraight` | → OpenGrass road |
| `WaterToOpenIceRoadStraight` | → OpenIce road |
| `WaterToOpenTechRoadStraight` | → OpenTech road |

---

## Notes for Agents

- Water terrain blocks define the **visual water body** — lakes, rivers, moats around the track.
- `WaterGrass*` and `WaterDirt*` are most common in Stadium maps (water hazard around track).
- The `RampRoad*` variants let cars drive out of the water up onto a road (useful for stunt/amphibious sections).
- `WaterWall` creates clean rectangular pool borders.
- Water blocks are typically placed at Y=8 (one step below ground level Y=9) so the water surface appears flush with the ground.
