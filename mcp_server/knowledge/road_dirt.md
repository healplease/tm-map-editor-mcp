# RoadDirt Blocks (226)

**Surface**: Brown/tan dirt and gravel.
**Grip**: Medium-low. Cars slide and drift more than on Tech.
**Prefix**: `RoadDirt`
**Pattern**: Nearly identical suffix set to RoadTech — see `road_tech.md` for suffix meanings.

---

## Gameplay Gates

| Block name | Purpose |
|---|---|
| `RoadDirtStart` | Start gate on dirt |
| `RoadDirtFinish` | Finish gate on dirt |
| `RoadDirtCheckpoint` | Checkpoint on dirt |
| `RoadDirtCheckpointSlopeDown` | Checkpoint on downhill dirt |
| `RoadDirtCheckpointSlopeUp` | Checkpoint on uphill dirt |
| `RoadDirtCheckpointTiltLeft` | Checkpoint on left-banked dirt |
| `RoadDirtCheckpointTiltRight` | Checkpoint on right-banked dirt |
| `RoadDirtMultilap` | Multilap gate |

## Core Shape Blocks

| Block name | Description |
|---|---|
| `RoadDirtStraight` | 1-block straight dirt road |
| `RoadDirtCurve` | 90° turn (single radius — tighter than Tech Curve2) |
| `RoadDirtSlope` | Slope segment |
| `RoadDirtSlopeBase` | Slope bottom entry |
| `RoadDirtSlopeBaseCurve` | Slope entry with turn |
| `RoadDirtSlopeStart` | Uphill ramp start |
| `RoadDirtSlopeEnd` | Top of ramp |
| `RoadDirtSlopeStraight` | Mid-run straight slope |
| `RoadDirtSlopeUTop` | Hill crest |
| `RoadDirtSlopeUBottom` | Valley bottom |
| `RoadDirtSlopeUBottomInGround` | Valley dipping underground |
| `RoadDirtSlopeUBottomX` | Wider valley |
| `RoadDirtSlopeUTopX` | Wider crest |
| `RoadDirtSlopeHole` | Slope with stunt hole |

## Banked Sections

| Block name | Description |
|---|---|
| `RoadDirtBankLeft` | Banked dirt, tilted left |
| `RoadDirtBankRight` | Banked dirt, tilted right |
| `RoadDirtTiltStraight` | Banked straight |
| `RoadDirtTiltCurve` | Banked curve |
| `RoadDirtTiltTransition` | Flat → banked transition |
| `RoadDirtTiltSwitchLeft/Right` | Banking direction switch |
| `RoadDirtTiltHole` | Banked stunt hole |

## Diagonal, Branch, Chicane, Narrow

Same naming pattern as RoadTech:
- `RoadDirtDiagLeft*` / `RoadDirtDiagRight*`
- `RoadDirtBranchCross`, `RoadDirtBranchTShaped`, `RoadDirtBranchYShaped`
- `RoadDirtChicaneX` (single), `RoadDirtChicaneX2Left/Right`
- `RoadDirtNarrowCenter/Side` and slope/tilt variants
- `RoadDirtWave` — wavy bumpy dirt (unique to dirt)

## Penalty Zones

| Block name | Description |
|---|---|
| `RoadDirtPenalty` | Standard penalty zone |
| `RoadDirtPenaltyDirt` | Penalty (dirt visual) |
| `RoadDirtPenaltyIce` | Penalty (ice visual) |
| `RoadDirtSlopePenalty` | Penalty on slope |

## Special Physics Modifiers

Same set as RoadTech — `SpecialBoost`, `SpecialTurbo`, `SpecialTurboRoulette`,
`SpecialCruise`, `SpecialFragile`, `SpecialNoBrake`, `SpecialNoEngine`,
`SpecialNoSteering`, `SpecialReset`, `SpecialSlowMotion`.
Each with `Slope`, `Tilt`, `DiagLeft`, `DiagRight` sub-variants.

## Surface Transitions (Dirt → other)

| Block name | Joins to |
|---|---|
| `RoadDirtToRoadTech` | ← most important: Tech→Dirt join |
| `RoadDirtToRoadIce` | Ice section |
| See also Platform families | for elevated dirt transition blocks |

---

## Notes for Agents

- `RoadDirtCurve` is a single entry (not Curve1–5 like Tech). It corresponds roughly to a medium radius curve.
- `RoadDirtWave` is a unique dirt-only block — a wavy undulating surface for off-road feel.
- Banked dirt uses `BankLeft/BankRight` naming (older convention), not `TiltLeft/TiltRight` — though both exist depending on the block. Always check `get_available_blocks()` to confirm.
