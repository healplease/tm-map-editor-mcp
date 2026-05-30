# Platform Blocks

Platforms are **flat elevated surfaces** — no road markings, no defined grip direction.
They form the structural floor/walls of elevated track islands, jump pads, and decorative geometry.

---

## Platform Families

| Prefix | Surface | Count | Typical use |
|---|---|---|---|
| `PlatformTech` | Grey/white smooth panels | 186 | Tech islands, jump tables, elevated corridors |
| `PlatformGrass` | Green grass panels | 186 | Penalty/out-of-bounds areas, scenic elevated terrain |
| `PlatformDirt` | Brown dirt panels | 186 | Elevated dirt sections, hill-tops |
| `PlatformIce` | White ice panels | 186 | Elevated ice regions |
| `PlatformWater` | Water surface panels | 23 | Aquatic platforms |
| `PlatformBase` | Generic base platform | 1 | Basic unthemed flat base |

---

## PlatformTech (186) — Most Commonly Used

### Gameplay Gates

| Block name | Purpose |
|---|---|
| `PlatformTechStart` | Start gate on platform |
| `PlatformTechCheckpoint` | Checkpoint |
| `PlatformTechCheckpointSlopeDown/Up` | Checkpoint on platform slope |
| `PlatformTechWallCheckpointDown/Up/Left/Right` | Wall-mounted checkpoint (4 orientations) |

### Base / Floor Tiles

| Block name | Description |
|---|---|
| `PlatformTechFloor` | Flat floor tile (most used — fill empty elevated areas) |
| `PlatformBase` | Generic base, no surface theme |

### Slopes

| Block name | Description |
|---|---|
| `PlatformTechSlope` | Generic slope |
| `PlatformTechSlopeBase` | Bottom of slope |
| `PlatformTechSlopeBaseCurve` | Slope bottom + turn |
| `PlatformTechSlope2Start` | Steeper slope start |
| `PlatformTechSlope2End` | Steeper slope end |
| `PlatformTechSlope2Straight` | Steeper slope straight |
| `PlatformTechSlopeTransition` | Flat → slope angle |

### Curves and Walls

| Block name | Description |
|---|---|
| `PlatformTechWallStraight` | Vertical wall, straight |
| `PlatformTechWallCurve` | Vertical wall, curved |
| `PlatformTechWallOutCurve` | Outer curved wall |
| `PlatformTechWallStraightSponsorsBottom` | Wall with sponsor logos (bottom) |
| `PlatformTechWallStraightSponsorsTop` | Wall with sponsor logos (top) |

### Diagonal Variants

`PlatformTechDiag` — flat diagonal platform tile (45°).
`PlatformTechTiltTransition` — transition from flat to tilted platform.

### Transitions (Platform ↔ Road)

| Block name | Joins to |
|---|---|
| `PlatformTechToRoadTech` | RoadTech surface |
| `PlatformTechToRoadTechDiagLeft` | RoadTech via diagonal left |
| `PlatformTechToRoadTechDiagRight` | RoadTech via diagonal right |
| `PlatformTechToDecoWall` | DecoWall edge |
| `PlatformTechToDecoWallCurve` | DecoWall with curve |

### Loops

| Block name | Description |
|---|---|
| `PlatformTechLoopStart` | Start of a loop structure |
| `PlatformTechLoopEnd` | End of a loop structure |
| `PlatformTechLoopOutStart` | Outer loop beginning |
| `PlatformTechLoopStartCurve` | Loop start with curve |
| `PlatformTechLoopEndCurve` | Loop end with curve |
| `PlatformTechLoopStartSponsors` | Loop start with sponsor branding |

### Special Physics Modifiers

Same set as Road surfaces. Examples:
- `PlatformTechSpecialBoost` / `PlatformTechSpecialBoostSlope` / `PlatformTechSpecialBoostTilt`
- `PlatformTechSpecialTurbo`, `PlatformTechSpecialCruise`, `PlatformTechSpecialFragile`
- `PlatformTechSpecialNoBrake`, `PlatformTechSpecialNoEngine`, `PlatformTechSpecialNoSteering`
- `PlatformTechSpecialReset`, `PlatformTechSpecialSlowMotion`
- `PlatformTechSpecialTurboRoulette`

---

## PlatformGrass / PlatformDirt / PlatformIce (186 each)

These share the exact same suffix set as PlatformTech.
Only the surface visual/material differs.

Quick reference — all three have:
- `Platform<Surface>Checkpoint` / `Start` / `Finish` / `Multilap`
- `Platform<Surface>Slope` / `SlopeBase` / `SlopeStraight` etc.
- `Platform<Surface>Curve` / `Diag`
- `Platform<Surface>Loop*`
- `Platform<Surface>SpecialBoost` etc. (full modifier set)

Replace `<Surface>` with `Grass`, `Dirt`, or `Ice`.

### Unique to Grass

| Block name | Description |
|---|---|
| `PlatformGrassBase` | Standard grass base tile |
| `PlatformGrassBaseFlip` | Grass base, flipped orientation |
| `PlatformGrassBaseWithHole` | Base tile with stunt hole |

---

## PlatformWater (23)

Smaller family for aquatic platform sections.

| Block name | Description |
|---|---|
| `PlatformWaterBase` | Flat water platform base |
| `PlatformWaterBaseToRoadWater` | Transition to RoadWater |
| `PlatformWaterCheckpoint` | Checkpoint |
| `PlatformWaterDiag` | Diagonal tile |
| `PlatformWaterFinish` | Finish gate |
| `PlatformWaterMultilap` | Multilap gate |
| `PlatformWaterRampBase` | Ramp bottom |
| `PlatformWaterStart` | Start gate |
| `PlatformWaterSpecialBoost/Cruise/Fragile/...` | Full modifier set |
| `PlatformWaterToDecoWallWaterSlope` | Transition to water wall |

---

## Notes for Agents

- `PlatformTechFloor` is the go-to block to fill flat elevated areas with a neutral driveable surface.
- Platform slopes use a **steeper angle** than Road slopes — useful for dramatic downhill sections.
- Grass/Dirt/Ice platforms are typically used for **out-of-bounds** penalty areas or scenic terrain at the sides of the track.
- To connect a platform to a road, always use the matching `To<Surface>` transition block.
