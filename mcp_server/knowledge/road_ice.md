# RoadIce Blocks (217)

**Surface**: White/light blue ice and snow.
**Grip**: Very low. Cars slide heavily. Use for challenge sections requiring precise braking.
**Prefix**: `RoadIce`
**Pattern**: Suffix set is identical to RoadTech/RoadDirt — see `01_suffix_glossary.md`.

---

## Gameplay Gates

| Block name | Purpose |
|---|---|
| `RoadIceStart` | Start gate on ice |
| `RoadIceFinish` | Finish gate on ice |
| `RoadIceCheckpoint` | Checkpoint |
| `RoadIceCheckpointSlopeDown/Up` | Checkpoint on slope |
| `RoadIceCheckpointTiltLeft/Right` | Checkpoint on banked section |
| `RoadIceMultilap` | Multilap gate |

## Core Shapes

Same structure as RoadDirt:

| Block name | Description |
|---|---|
| `RoadIceStraight` | 1-block straight |
| `RoadIceCurve` | 90° turn |
| `RoadIceSlope` / `SlopeBase` / `SlopeStraight` | Slope variants |
| `RoadIceSlopeStart` / `SlopeEnd` | Ramp entry/exit |
| `RoadIceSlopeUTop` / `SlopeUBottom` | Hill crest / valley |
| `RoadIceSlopeUBottomInGround` | Underground valley |
| `RoadIceHole` / `SlopeHole` | Stunt holes |

## Banked Sections

| Block name | Description |
|---|---|
| `RoadIceTiltStraight` | Banked straight |
| `RoadIceTiltCurve` | Banked curve |
| `RoadIceTiltTransition` | Flat → banked join |
| `RoadIceTiltSwitchLeft/Right` | Banking direction switch |

## Diagonal, Branch, Chicane, Narrow

- `RoadIceDiagLeft*` / `RoadIceDiagRight*`
- `RoadIceBranchCross`, `RoadIceBranchTShaped`, `RoadIceBranchYShaped`
- `RoadIceChicaneX`, `RoadIceChicaneX2Left/Right`, `RoadIceChicaneX3Left/Right`
- `RoadIceNarrowCenter/Side` + slope/tilt variants

## Penalty Zones

`RoadIcePenalty`, `RoadIcePenaltyDirt`, `RoadIcePenaltyIce`,
`RoadIceSlopePenalty` and variants.

## Special Physics Modifiers

Same full set as other Road surfaces:
`SpecialBoost`, `SpecialTurbo`, `SpecialTurboRoulette`, `SpecialCruise`,
`SpecialFragile`, `SpecialNoBrake`, `SpecialNoEngine`, `SpecialNoSteering`,
`SpecialReset`, `SpecialSlowMotion`.

## Surface Transitions

| Block name | Joins to |
|---|---|
| `RoadIceToRoadTech` | Tech surface |
| `RoadIceToRoadDirt` | Dirt surface |

---

## Notes for Agents

- Ice sections are dramatically harder to drive — keep them short unless the map is ice-focused.
- Banked ice curves (`RoadIceTiltCurve`) help compensate for reduced grip.
- `RoadIcePenaltyIce` is commonly used as a wide penalty zone around ice tracks.
