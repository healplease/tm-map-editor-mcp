# Structural & Scenic Prop Blocks

Covers three small families of architectural and atmospheric prop elements.

---

## Structure Blocks (22) — Structural Geometry

Bare structural elements: bases, columns, crossbeams.
**Prefix**: `Structure`

| Block name | Description |
|---|---|
| `StructureBase` | Base plate / foundation |
| `StructureStraight` | Straight structural panel |
| `StructureStraightInTrackWallStraight` | Straight structure panel embedded in TrackWall |
| `StructureCornerIn` | Inside corner |
| `StructureCornerOut` | Outside corner |
| `StructureCross` | 4-way crossing |
| `StructureTShaped` | T-junction |
| `StructureDeadend` | Dead-end cap |
| `StructureDeadendInTrackWallStraight` | Dead-end cap inside TrackWall |
| `StructureSupportStraight` | Support column, straight |
| `StructureSupportCorner` | Support column, corner |
| `StructureSupportCornerSmall` | Small corner support |
| `StructureSupportCornerSmallDiag` | Small diagonal corner support |
| `StructureSupportCross` | Cross support |
| `StructureSupportCurve` | Curved support |
| `StructureSupportDeadend` | Support at dead end |
| `StructureSupportTShaped` | T-shaped support |

**Use**: Building structural underpinnings of elevated platforms and stages.
`StructureStraightInTrackWallStraight` embeds a structural element inside a TrackWall for seamless stadium scaffolding.

---

## Technics Blocks (35) — Tech Screens & Equipment

Screens, monitors, and technical equipment props placed in the environment.
**Prefix**: `Technics` or `StageTechnics` (the StageTechnics sub-group is documented in `stage.md`).

| Block name | Description |
|---|---|
| `TechnicsScreen` | Tech screen / monitor panel (generic prop) |

> The full `Technics` family (35 blocks) includes various screen sizes, orientations, and mounting configurations. Use `get_available_blocks()` and filter by `Technics` for the complete current list.

**Use**: Add information screens, sponsor displays, and electronic signage to the track environment.

---

## Stand Blocks (10) — Spectator Stands

Spectator grandstand seating geometry.
**Prefix**: `Stand`

| Block name | Description |
|---|---|
| `StandStraight` | Straight grandstand section |
| `StandCornerIn` | Inside corner of stands |
| `StandCornerOut` | Outside corner of stands |
| `StandDiagIn` | Diagonal inner stand section |
| `StandDiagOut` | Diagonal outer stand section |
| `StandStraightOnDecoWall` | Stands mounted on a DecoWall |
| `StandCornerInOnDecoWall` | Inner corner stands on DecoWall |
| `StandCornerOutOnDecoWall` | Outer corner stands on DecoWall |
| `StandDiagInOnDecoWall` | Diagonal inner stands on DecoWall |
| `StandDiagOutOnDecoWall` | Diagonal outer stands on DecoWall |

**Use**: Place spectator stands around the outside of the track. The `OnDecoWall` variants attach directly to an existing DecoWall for a stadium feel.

---

## Placement Tips

- `Structure*` supports should be placed underneath elevated `Platform*` or `Stage*` blocks to fill the visual gap between the track and the ground.
- `Stand*` typically goes at the periphery of the map, facing the track.
- `StandStraight` + `StandCornerIn/Out` tile together like road blocks to form a complete grandstand curve.
