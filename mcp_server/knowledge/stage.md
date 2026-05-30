# Stage Blocks (53)

**Type**: Structural / scenic stage elements — **not driveable road**.
**Purpose**: These blocks represent the physical structure of a race stage:
supports, platforms, ramps, and lighting/tech rigs used to build the visual
scaffolding of a venue around the track.
**Prefix**: `Stage`

Stage blocks have three sub-groups:
- **`Stage` (bare prefix)** — the main stage surface/floor geometry
- **`StageStructure`** — structural framework (beams, columns, panels)
- **`StageSupport`** — support pillars and understructure
- **`StageTechnics`** — lighting, tech rigs, equipment panels

---

## Main Stage Geometry

| Block name | Description |
|---|---|
| `StageStraight` | Straight stage panel |
| `StageCornerIn` | Inside corner of stage |
| `StageCornerOut` | Outside corner of stage |
| `StageCross` | 4-way crossing |
| `StageTShaped` | T-junction |
| `StageCurve1In` | Tight curve, inner edge |
| `StageCurve1Out` | Tight curve, outer edge |
| `StageCurve2In` | Medium curve, inner |
| `StageCurve2Out` | Medium curve, outer |
| `StageCurve3In` | Wide curve, inner |
| `StageCurve3Out` | Wide curve, outer |
| `StageDoubleCurve1` | Double (S-curve) tight |
| `StageDoubleCurve2` | Double curve medium |
| `StageDoubleCurve3` | Double curve wide |
| `StageDiagIn` | Diagonal panel, inner |
| `StageDiagOut` | Diagonal panel, outer |
| `StageRampLeft` | Ramp going left |
| `StageRampRight` | Ramp going right |
| `StageSlopeStraightLeft` | Slope straight, left-side |
| `StageSlopeStraightRight` | Slope straight, right-side |
| `StageSlopeStraightLeftInStageStraight` | Slope left embedded in straight |
| `StageSlopeStraightRightInStageStraight` | Slope right embedded in straight |

## Structure Panels (StageStructure)

Framework and side-panel elements that form the walls and ribs of the stage.

| Block name | Description |
|---|---|
| `StageStructureStraight` | Straight structure panel |
| `StageStructureCornerIn/Out` | Corner structure |
| `StageStructureCross` | 4-way structural crossmember |
| `StageStructureTShaped` | T-shaped structural join |
| `StageStructureCurve1–3 In/Out` | Curved structural panels |
| `StageStructureDiagIn/Out` | Diagonal structural panels |

## Support Pillars (StageSupport)

Vertical supports that hold up elevated stage sections.

| Block name | Description |
|---|---|
| `StageSupportStraight` | Straight support column |
| `StageSupportCornerIn/Out` | Corner pillar |
| `StageSupportCross` | Cross support |
| `StageSupportTShaped` | T-shaped support |
| `StageSupportCurve1–3 In/Out` | Curved support |
| `StageSupportDiagIn/Out` | Diagonal support |

## Technics / Lighting (StageTechnics)

Tech props and lighting rigs for stage atmosphere.

| Block name | Description |
|---|---|
| `StageTechnicsLight` | Standard light rig |
| `StageTechnicsLightDeadend` | Light at end of run |
| `StageTechnicsLightDown` | Downward-facing light |
| `StageTechnicsLightStraight` | Light along straight |
| `StageTechnicsLightToStructure` | Light transitioning to structure panel |

---

## Notes for Agents

- Stage blocks are **decorative/structural** — not intended as driveable track surfaces.
- Use them to build grandstands, venue scaffolding, and spectator areas around the track.
- Pair `Stage*` with `StageStructure*` and `StageSupport*` to build a complete venue structure.
- `In` vs `Out` suffixes refer to the **inner** (concave) and **outer** (convex) edge of a curved element.
- These blocks do not appear in the driving path — place them at the sides or above the track.
