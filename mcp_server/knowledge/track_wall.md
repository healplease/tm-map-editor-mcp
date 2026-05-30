# TrackWall Blocks (154)

**Type**: Walls that run alongside the road, creating enclosed track corridors and tunnels.
**Prefix**: `TrackWall`
**Important**: TrackWall blocks are placed **beside** road blocks, not instead of them.
They form the side walls of a track — essentially a second layer on top of the road layout.

---

## Core Straight and Curve Walls

| Block name | Description |
|---|---|
| `TrackWallStraight` | Straight wall segment (1 block wide, full height) |
| `TrackWallCurve` | 90° curved wall |
| `TrackWallSlope` | Wall on a slope |
| `TrackWallSlopeBase` | Wall at slope base |
| `TrackWallSlopeBaseCurve` | Wall at slope base + turn |
| `TrackWallSlopeStart` | Wall at start of slope |
| `TrackWallSlopeEnd` | Wall at top of slope |
| `TrackWallSlopeStraight` | Wall along mid-slope |
| `TrackWallSlopeUTop` | Wall at hill crest |
| `TrackWallSlopeUBottom` | Wall at valley |
| `TrackWallSlopeUBottomInGround` | Wall at underground valley |
| `TrackWallSlopeUBottomX` | Wall at wider valley |
| `TrackWallSlopeUTopX` | Wall at wider crest |
| `TrackWallSlopeHole` | Wall alongside stunt hole on slope |
| `TrackWallHole` | Wall alongside flat stunt hole |
| `TrackWallDeadendRound` | Rounded wall deadend (closes a corridor) |

## Banked / Tilted Walls

| Block name | Description |
|---|---|
| `TrackWallTiltStraight` | Wall on banked straight |
| `TrackWallTiltCurve` | Wall on banked curve |
| `TrackWallTiltTransition` | Wall on flat→banked transition |
| `TrackWallTiltSwitchLeft` | Wall on banking direction switch (left) |
| `TrackWallTiltSwitchRight` | Wall on banking direction switch (right) |
| `TrackWallTiltHole` | Wall on banked stunt hole |

## Diagonal Walls

| Block name | Description |
|---|---|
| `TrackWallDiagLeftStraightX` | Diagonal wall, left direction |
| `TrackWallDiagLeftChicaneLeft/Right` | Diagonal wall on chicane |
| `TrackWallDiagLeftHole` | Diagonal wall on hole |
| `TrackWallDiagLeftStartCurve` | Diagonal wall, curve start |
| `TrackWallDiagLeftStartStraightX` | Diagonal wall, straight start |
| `TrackWallDiagRight*` | Same for right diagonal |
| `TrackWallDiagSwitchCurve` | Diagonal switch via curve |
| `TrackWallDiagSwitchStraightX` | Diagonal switch via straight |

## Junctions / Branches

| Block name | Description |
|---|---|
| `TrackWallBranchCross` | 4-way wall crossing |
| `TrackWallBranchCurve` | Branching curved wall |
| `TrackWallBranchStraightX` | Branching straight wall |
| `TrackWallBranchTShaped` | T-junction wall |
| `TrackWallBranchToDiagLeft` | Branch leading to diagonal left |
| `TrackWallBranchToDiagRight` | Branch leading to diagonal right |
| `TrackWallBranchYShaped` | Y-junction wall |

## Chicane Walls

| Block name | Description |
|---|---|
| `TrackWallChicaneX` | Wall on chicane |

## Arch / Tunnel Walls

| Block name | Description |
|---|---|
| `TrackWallArch` | Full arch over the track |
| `TrackWallArchSlopeEnd` | Arch at slope end |
| `TrackWallArchSlopeStraight` | Arch along slope |
| `TrackWallArchSlopeUBottom` | Arch at valley |
| `TrackWallArchSlopeUBottomX` | Arch at wide valley |

## Water Track Walls

Variants of the standard TrackWall for water-themed tracks.

| Block name | Description |
|---|---|
| `TrackWallWaterStraight` | Water-theme straight wall |
| `TrackWallWaterCurve` | Water-theme curved wall |
| `TrackWallWaterHole` | Water-theme wall on hole |
| `TrackWallWaterChicaneX` | Water-theme chicane wall |
| `TrackWallWaterBranchCross` | Water-theme 4-way |
| `TrackWallWaterBranchTShaped` | Water-theme T-junction |
| `TrackWallWaterSlopeEnd` | Water-theme slope end |
| `TrackWallWaterSlopeStraight` | Water-theme slope straight |
| `TrackWallWithHoleWater` | Water-theme hole variant |
| `TrackWallWaterSpecialBoost/Turbo/Cruise/...` | Water walls with physics modifiers |

## Surface Transitions (TrackWall → Road)

| Block name | Joins to |
|---|---|
| `TrackWallToRoadTech` | Opens into RoadTech |
| `TrackWallToRoadDirt` | Opens into RoadDirt |
| `TrackWallToRoadBump` | Opens into RoadBump |
| `TrackWallToRoadIce` | Opens into RoadIce |

---

## Notes for Agents

- TrackWall blocks create the **enclosed channel** effect common in Stadium maps.
- They are placed at the same X/Z position as the road block but typically at Y+1 (one step above road level) or alongside on an adjacent grid cell.
- The `Arch` variants create a roof spanning the track — use them to build tunnels.
- All TrackWall suffix shapes mirror the road shapes, so if you placed `RoadTechCurve2`, place `TrackWallCurve` at the same location (or adjacent) to close the walls.
