# RoadBump Blocks (220)

**Surface**: Dark bumpy asphalt / rough tarmac.
**Grip**: Medium. Has a slightly rough feel; commonly used for penalty areas, back-roads, and rally-style tracks.
**Prefix**: `RoadBump`
**Pattern**: Suffix set is identical to RoadDirt/RoadTech — see `01_suffix_glossary.md`.

---

## Gameplay Gates

| Block name | Purpose |
|---|---|
| `RoadBumpStart` | Start gate |
| `RoadBumpFinish` | Finish gate |
| `RoadBumpCheckpoint` | Checkpoint |
| `RoadBumpCheckpointSlopeDown/Up` | Checkpoint on slope |
| `RoadBumpCheckpointTiltLeft/Right` | Checkpoint on banked section |
| `RoadBumpMultilap` | Multilap gate |

## Core Shapes

| Block name | Description |
|---|---|
| `RoadBumpStraight` | 1-block straight |
| `RoadBumpCurve` | 90° turn |
| `RoadBumpSlope` | Generic slope |
| `RoadBumpSlopeBase` | Slope bottom entry |
| `RoadBumpSlopeBaseCurve` | Slope entry with turn |
| `RoadBumpSlopeStart` | Uphill ramp start |
| `RoadBumpSlopeEnd` | Ramp top |
| `RoadBumpSlopeStraight` | Mid-run slope |
| `RoadBumpSlopeUTop` / `SlopeUBottom` | Hill crest / valley |
| `RoadBumpSlopeUBottomInGround` | Underground valley |
| `RoadBumpSlopeUBottomX` / `SlopeUTopX` | Wide variants |
| `RoadBumpSlopeHole` | Slope with stunt hole |
| `RoadBumpHole` | Flat stunt hole |

## Banked Sections

| Block name | Description |
|---|---|
| `RoadBumpTiltStraight` | Banked straight |
| `RoadBumpTiltCurve` | Banked curve |
| `RoadBumpTiltTransition` | Flat → banked join |
| `RoadBumpTiltSwitchLeft/Right` | Banking direction switch |
| `RoadBumpTiltHole` | Banked hole |
| `RoadBumpTiltPenalty` | Banked penalty |

## Diagonal, Branch, Chicane, Narrow

All follow the same pattern as RoadTech:
- `RoadBumpDiagLeft*` / `RoadBumpDiagRight*`
- `RoadBumpBranchCross`, `RoadBumpBranchTShaped`, `RoadBumpBranchYShaped`
- `RoadBumpChicaneX`, `RoadBumpChicaneX2Left/Right`, `RoadBumpChicaneX3Left/Right`
- `RoadBumpNarrowCenter/Side` + slope/tilt variants

## Penalty Zones

`RoadBumpPenalty`, `RoadBumpPenaltyDirt`, `RoadBumpPenaltyIce`,
`RoadBumpSlopePenalty`, `RoadBumpSlopePenaltyDirt/Ice`,
`RoadBumpTiltPenaltyDirt/Ice`

## Special Physics Modifiers

Same set as RoadTech/RoadDirt:
`SpecialBoost`, `SpecialTurbo`, `SpecialTurboRoulette`, `SpecialCruise`,
`SpecialFragile`, `SpecialNoBrake`, `SpecialNoEngine`, `SpecialNoSteering`,
`SpecialReset`, `SpecialSlowMotion`.
Each with Slope, Tilt, DiagLeft, DiagRight sub-variants.

---

## Notes for Agents

- RoadBump is the standard **penalty zone** surface in stadium maps — cars can drive on it but take a time penalty.
- It is also used to create back-road areas, pit lanes, and texture variety without changing grip significantly.
- Structurally identical to RoadDirt from a naming perspective; the difference is purely visual and audio.
