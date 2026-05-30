# RoadTech Blocks (259)

**Surface**: White/grey smooth plastic — the classic Stadium surface.
**Grip**: High. Fast, responsive handling. Default surface for speed and precision sections.
**Prefix**: `RoadTech`

---

## Gameplay Gates (must-have)

| Block name | Purpose |
|---|---|
| `RoadTechStart` | Start gate. Direction = direction car approaches FROM (opposite of travel). |
| `RoadTechFinish` | Finish gate. Same orientation rule as Start. |
| `RoadTechCheckpoint` | Checkpoint gate embedded in road. |
| `RoadTechCheckpointSlopeDown` | Checkpoint on downhill slope. |
| `RoadTechCheckpointSlopeUp` | Checkpoint on uphill slope. |
| `RoadTechCheckpointTiltLeft` | Checkpoint on left-banked road. |
| `RoadTechCheckpointTiltRight` | Checkpoint on right-banked road. |
| `RoadTechMultilap` | Multilap gate for lap races. |

## Straight Segments

| Block name | Description |
|---|---|
| `RoadTechStraight` | 1-block straight (most common building block) |
| `RoadTechStraightX2` | 2-block straight |
| `RoadTechStraightX4` | 4-block straight |

## Curves (90° turns)

| Block name | Turn radius | Notes |
|---|---|---|
| `RoadTechCurve1` | ~1 block | Tightest possible turn |
| `RoadTechCurve2` | ~2 blocks | Standard corner |
| `RoadTechCurve3` | ~3 blocks | Wide sweeper |
| `RoadTechCurve4` | ~4 blocks | Very wide |
| `RoadTechCurve5` | ~5 blocks | Widest available |

## Slopes (elevation change)

| Block name | Description |
|---|---|
| `RoadTechSlope` | Generic slope segment |
| `RoadTechSlopeBase` | Bottom of slope — smooth join from flat to incline |
| `RoadTechSlopeBaseCurve` | SlopeBase combined with a 90° turn |
| `RoadTechSlopeStart` | Entry to slope (uphill ramp begins) |
| `RoadTechSlopeEnd` | Top of slope (joins flat at top) |
| `RoadTechSlopeStraight` | Mid-run straight slope |
| `RoadTechSlopeUTop` | Summit / hill crest |
| `RoadTechSlopeUBottom` | Valley bottom |
| `RoadTechSlopeUBottomInGround` | Valley that dips underground |
| `RoadTechSlopeUBottomX` | Wider valley |
| `RoadTechSlopeUTopX` | Wider summit |
| `RoadTechSlopeHole` | Slope with stunt hole |

## Banked / Tilted Sections

| Block name | Description |
|---|---|
| `RoadTechBankLeft` | Banked road tilted left (older name) |
| `RoadTechBankRight` | Banked road tilted right |
| `RoadTechTiltStraight` | Straight with banking |
| `RoadTechTiltCurve` | Curve with banking |
| `RoadTechTiltTransition` | Flat → banked transition |
| `RoadTechTiltSwitchLeft` | Banking switches: right→left |
| `RoadTechTiltSwitchRight` | Banking switches: left→right |
| `RoadTechTiltHole` | Banked stunt hole |
| `RoadTechTiltPenalty` | Banked penalty zone |
| `RoadTechTiltPenaltyDirt` | Banked penalty (dirt visual) |
| `RoadTechTiltPenaltyIce` | Banked penalty (ice visual) |

## Loop

| Block name | Description |
|---|---|
| `RoadTechLoop` | Full 360° vertical loop (places as a 2×4 tall set of blocks) |

## Diagonal Sections (45°)

These blocks run diagonally across grid cells.

| Block name | Description |
|---|---|
| `RoadTechDiagLeft*` | Diagonal variants turning left (Checkpoint, Chicane, Hole, Loop, etc.) |
| `RoadTechDiagRight*` | Same variants turning right |
| `RoadTechDiagSwitchCurve` | Diagonal reversal via curve |
| `RoadTechDiagSwitchStraightX` | Diagonal reversal via straight |

## Junctions / Intersections

| Block name | Description |
|---|---|
| `RoadTechBranchCross` | 4-way crossroads |
| `RoadTechBranchTShaped` | T-junction |
| `RoadTechBranchYShaped2X3` | Y-junction with slope capability |
| `RoadTechBranchYShaped2X3SlopeDown` | Y-junction sloping downward |
| `RoadTechBranchYShaped2X3SlopeUp` | Y-junction sloping upward |
| `RoadTechBranchCurve` | Branch with curved arm |
| `RoadTechBranchStraightX4Left` | Straight with left branch |
| `RoadTechBranchStraightX4Right` | Straight with right branch |
| `RoadTechBranchToDiagLeft` | Branch leading into diagonal left |
| `RoadTechBranchToDiagRight` | Branch leading into diagonal right |

## Chicanes

| Block name | Description |
|---|---|
| `RoadTechChicaneX2Left` | 2-block chicane, left-first |
| `RoadTechChicaneX2Right` | 2-block chicane, right-first |
| `RoadTechChicaneX2SlopeLeft` | Chicane on slope, left-first |
| `RoadTechChicaneX2SlopeRight` | Chicane on slope, right-first |
| `RoadTechChicaneX2TiltLeft` | Chicane banked left |
| `RoadTechChicaneX2TiltRight` | Chicane banked right |
| `RoadTechChicaneX3Left` | 3-block chicane, left-first |
| `RoadTechChicaneX3Right` | 3-block chicane, right-first |
| etc. | Same pattern for Slope/Tilt variants |

## Narrow Variants (half-width road)

| Block name | Description |
|---|---|
| `RoadTechNarrowCenter` | Narrow road, centred |
| `RoadTechNarrowSide` | Narrow road, side-offset |
| `RoadTechNarrowSlopeCenter/Left/Right` | Narrow road on slope |
| `RoadTechNarrowTiltCenter/Left/Right` | Narrow road banked |

## Penalty Zones

| Block name | Description |
|---|---|
| `RoadTechPenalty` | Full-width penalty zone |
| `RoadTechPenaltyDirt` | Penalty with dirt visual |
| `RoadTechPenaltyIce` | Penalty with ice visual |
| `RoadTechSlopePenalty` | Penalty on slope |
| `RoadTechSlopePenaltyDirt/Ice` | Slope penalty variants |
| `RoadTechDiagLeft/RightPenalty` | Penalty on diagonal section |

## Special Physics Modifiers

Each modifier comes in flat, slope, and tilt variants.

| Block name | Effect |
|---|---|
| `RoadTechSpecialBoost` | Speed boost pad |
| `RoadTechSpecialTurbo` | Strong turbo boost |
| `RoadTechSpecialTurboRoulette` | Random-direction turbo |
| `RoadTechSpecialCruise` | Constant-speed zone |
| `RoadTechSpecialFragile` | Block breaks after first use |
| `RoadTechSpecialNoBrake` | No braking allowed |
| `RoadTechSpecialNoEngine` | Engine cut |
| `RoadTechSpecialNoSteering` | Steering locked |
| `RoadTechSpecialReset` | Respawn if car leaves |
| `RoadTechSpecialSlowMotion` | Slow-motion zone |

Variants: add `Slope`, `SlopeDown`, `SlopeUp`, `Tilt`, `DiagLeft`, `DiagRight`
suffix as needed, e.g. `RoadTechSpecialBoostSlope`.

## Surface Transitions (Tech → other)

| Block name | Joins to |
|---|---|
| `RoadTechToRoadDirt` | RoadDirt |
| `RoadTechToRoadIce` | RoadIce (if exists — check `get_available_blocks`) |
| `RoadTechToPlatformDirt` | PlatformDirt |
| See also `PlatformTechToRoadTech` | coming from PlatformTech → RoadTech |

---

## Common Build Patterns

**Basic straight section**: `RoadTechStraight` repeated at same Y, same direction.

**Uphill slope run**:
```
RoadTechSlopeBase   (Y=9)
RoadTechSlopeStraight (Y=10)
RoadTechSlopeEnd    (Y=11)
```

**Banked corner**: `RoadTechTiltTransition` → `RoadTechTiltCurve` → `RoadTechTiltTransition`

**Start/Finish orientation**: direction = the direction the car *comes from*
(opposite of the direction of travel).
- Car travels South (+Z, dir=2): gate direction = 0 (North)
- Car travels East (+X, dir=1): gate direction = 3 (West)
