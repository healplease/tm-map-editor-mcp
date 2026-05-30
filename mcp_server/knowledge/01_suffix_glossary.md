# Suffix Glossary — What Every Block Name Suffix Means

Block names follow `<Family><Surface?><Geometry><Gameplay?><Modifier?>`.
Understanding the suffixes lets you predict a block's behaviour without
looking it up.

---

## Geometry Suffixes

| Suffix | Meaning |
|---|---|
| `Straight` | 1-block straight road segment |
| `StraightX2` | 2-block-long straight |
| `StraightX4` | 4-block-long straight |
| `Curve1` | Tight 90° turn (radius ≈ 1 block) |
| `Curve2` | Medium 90° turn (radius ≈ 2 blocks) — most common |
| `Curve3` | Wide 90° turn (radius ≈ 3 blocks) |
| `Curve4` | Extra-wide 90° turn |
| `Curve5` | Widest 90° turn |
| `Slope` | A slope of default pitch |
| `SlopeStart` | Start of uphill ramp (ground-to-elevated entry) |
| `SlopeEnd` | End of uphill ramp (top exit to flat) |
| `SlopeBase` | Bottom entry of a slope (flatter angle, smooth join to flat) |
| `SlopeBaseCurve` | SlopeBase with a 90° curve combined |
| `SlopeStraight` | Mid-run straight slope segment |
| `SlopeUTop` | Summit of a hill (slope up then levels off) |
| `SlopeUBottom` | Valley bottom (slope down then levels off) |
| `SlopeUBottomInGround` | Valley variant that dips slightly underground |
| `SlopeUBottomX` | Wider valley variant |
| `SlopeUTopX` | Wider summit variant |
| `TiltLeft` | Road surface banked (rolled) to the left — for cornering |
| `TiltRight` | Road surface banked to the right |
| `TiltTransition` | Smooth join between a flat and a tilted section |
| `TiltSwitchLeft` | Tilt switches from right-bank to left-bank (going left) |
| `TiltSwitchRight` | Tilt switches from left-bank to right-bank (going right) |
| `TiltCurve` | Curve with banking applied |
| `TiltHole` | Banked section with stunt hole |
| `TiltStraight` | Straight with banking |
| `TiltPenalty` | Banked penalty zone |
| `BankLeft` | Older alias for `TiltLeft` (found on dirt/bump) |
| `BankRight` | Older alias for `TiltRight` |
| `Loop` | Full vertical 360° loop |
| `DiagLeft` | Road runs at 45° angle, turning left |
| `DiagRight` | Road runs at 45° angle, turning right |
| `DiagSwitchCurve` | Diagonal switches from left to right via curve |
| `DiagSwitchStraightX` | Diagonal switches via straight |
| `BranchCross` | 4-way intersection (+) |
| `BranchTShaped` | T-intersection |
| `BranchYShaped` | Y-intersection (3-way, offset) |
| `BranchYShaped2X3` | Y-intersection with slope variants |
| `BranchCurve` | Junction with a curved branch |
| `BranchStraightX` | Junction with a straight branch |
| `BranchToDiagLeft` | Junction branching into a diagonal (left) |
| `BranchToDiagRight` | Junction branching into a diagonal (right) |
| `ChicaneX` | Single chicane (small S-bend) |
| `ChicaneX2Left` | 2-block chicane turning left first |
| `ChicaneX2Right` | 2-block chicane turning right first |
| `ChicaneX3Left` | 3-block chicane turning left first |
| `ChicaneX3Right` | 3-block chicane turning right first |
| `NarrowCenter` | Half-width road, centred on grid |
| `NarrowSide` | Half-width road, offset to one side |
| `NarrowSlopeCenter` | Narrow + slope, centred |
| `NarrowSlopeLeft` | Narrow + slope, left-offset |
| `NarrowSlopeRight` | Narrow + slope, right-offset |
| `NarrowTiltCenter` | Narrow + banked, centred |
| `NarrowTiltLeft` | Narrow + banked, left |
| `NarrowTiltRight` | Narrow + banked, right |
| `Hole` | Road with a pit/hole for stunt driving |
| `SlopeHole` | Slope with a stunt hole |
| `TiltHole` | Banked section with a stunt hole |
| `Wave` | Wavy/bumpy surface (mainly on dirt) |

---

## Gameplay Suffixes (gate integrated into block)

| Suffix | Meaning |
|---|---|
| `Start` | Block includes a start gate |
| `Finish` | Block includes a finish gate |
| `Checkpoint` | Block includes a checkpoint gate |
| `CheckpointSlopeDown` | Checkpoint gate on downhill slope |
| `CheckpointSlopeUp` | Checkpoint gate on uphill slope |
| `CheckpointTiltLeft` | Checkpoint gate on left-banked section |
| `CheckpointTiltRight` | Checkpoint gate on right-banked section |
| `Multilap` | Block includes a multilap (looping race) gate |
| `Penalty` | Penalty zone (driver is penalised for driving here) |
| `PenaltyDirt` | Penalty zone with dirt visual |
| `PenaltyIce` | Penalty zone with ice visual |
| `SlopePenalty` | Penalty zone on a slope |

---

## Special / Physics Modifier Suffixes

These suffixes add a physics-modifying surface effect to any road block.

| Suffix | Effect |
|---|---|
| `SpecialBoost` | Yellow speed boost pad — one-shot speed increase |
| `SpecialTurbo` | Turbo boost (stronger than boost) |
| `SpecialTurboRoulette` | Random-direction turbo boost |
| `SpecialCruise` | Cruise control — car holds a fixed speed |
| `SpecialFragile` | Block shatters after first contact |
| `SpecialNoBrake` | Brakes are disabled while on this block |
| `SpecialNoEngine` | Engine cut — car coasts, no throttle |
| `SpecialNoSteering` | Steering locked — car goes straight |
| `SpecialReset` | Car respawns if it leaves the road surface |
| `SpecialSlowMotion` | Slow-motion effect while on block |

Each special modifier also has `Slope`, `Tilt`, `DiagLeft`, `DiagRight`,
`SlopeDown`, `SlopeUp` sub-variants, e.g. `RoadTechSpecialBoostSlope`.

---

## Directional / Orientation Qualifiers

| Suffix | Meaning |
|---|---|
| `SlopeDown` | Slope variant descending (used in checkpoints/specials on downhill) |
| `SlopeUp` | Slope variant ascending |
| `Left` / `Right` | Block leans/branches/turns to that side |
| `Up` / `Down` | Gate or wall orientation (vertical placement) |
| `Inner` / `InnerCurve` | Inner edge of a corner element |
| `Outer` / `OuterCurve` | Outer edge of a corner element |
| `Center` | Centred variant |
| `Start` (on non-Start blocks) | Entry end of a geometric piece |
| `End` (on non-Finish blocks) | Exit end of a geometric piece |

---

## Transition Suffixes (cross-surface join blocks)

Transition blocks stitch two different road surfaces together seamlessly.
They always appear in pairs — place one at each end of the junction.

| Suffix pattern | Joins |
|---|---|
| `ToRoadTech` | → RoadTech surface |
| `ToRoadDirt` | → RoadDirt surface |
| `ToRoadIce` | → RoadIce surface |
| `ToPlatformTech` | → PlatformTech surface |
| `ToPlatformDirt` | → PlatformDirt surface |
| `ToDecoWall` | → DecoWall edge |
| `ToDecoWallCurve` | → DecoWall edge with curve |
| `ToZoneCenter` | → Open terrain zone (centre axis) |
| `ToZoneLeft` | → Open terrain zone (left boundary) |
| `ToZoneRight` | → Open terrain zone (right boundary) |
| `ToRoadInGrass` | Road embedded in open grass zone |
| `TiltTransition` | Flat → banked (no surface change) |
| `SlopeBase` / `SlopeBaseToSlope` | Flat → slope angle transition |

---

## Sponsor / Decoration Suffixes

| Suffix | Meaning |
|---|---|
| `SponsorsBottom` | Wall panel with sponsor logos at bottom |
| `SponsorsTop` | Wall panel with sponsor logos at top |
| `Sponsors` | Wall panel with sponsor logo |
