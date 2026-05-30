# Deco & Scenery Blocks

These blocks are **non-driveable** (or are placed at the sides/edges of the track).
Use them to fill in the environment, create walls, cliff faces, hills, and canopy arches.

---

## DecoHill (36) — Grass / Dirt / Ice Mounds

Small terrain mounds. Place outside the track boundaries for visual interest.
**Not driveable** — cars will go through them or stop.

| Block name | Description |
|---|---|
| `DecoHillSlope` | Standard grass hill slope |
| `DecoHillDeadendSlope` | Hill that ends at a cliff (no continuation) |
| `DecoHillDirtSlope` | Dirt-coloured hill slope |
| `DecoHillDirtDeadendSlope` | Dirt hill deadend |
| `DecoHillIceSlope` | Ice / snow hill slope |
| `DecoHillIceDeadendSlope` | Ice hill deadend |

> Tip: `DecoHillSlope` placed at map edges provides a natural-looking border that signals "out of bounds" to players without a hard wall.

---

## DecoCliff (192) — Rock Cliff Faces

Tall vertical cliff panels for map borders and canyon walls.
Three material variants: default (rock), Dirt, Ice.
All share the same shape suffix set: `Straight`, `CornerIn`, `CornerOut`, `MidStraight` etc.

### Key Blocks

| Block name | Description |
|---|---|
| `DecoCliffMidStraight` | Mid-height straight cliff wall |
| `DecoCliffMidCornerIn` | Mid cliff, inside corner |
| `DecoCliffMidCornerOut` | Mid cliff, outside corner |
| `DecoCliffTopStraight` | Top capstone of cliff |
| `DecoCliffTopCornerIn/Out` | Top corner caps |
| `DecoCliffToDecoPlatformSlopeBaseStraight` | Cliff transitioning to a platform slope |
| `DecoCliffToDecoPlatformSlopeBaseCornerIn/Out` | Corner variant |
| `DecoCliffDirt*` | Same shapes in dirt/brown material |
| `DecoCliffIce*` | Same shapes in ice/snow material |

### Typical Use

Stack `DecoCliffMidStraight` (multiple Y levels) then cap with `DecoCliffTopStraight`
to build canyon walls around the track perimeter.

---

## DecoWall (396) — Wall Panels

The largest scenery family. Walls, loop structures, arches.
Material variants: default (tech/grey), Dirt, Grass, Ice, Water.

### Flat Walls

| Block name | Description |
|---|---|
| `DecoWallBase` | Standard grey wall base tile |
| `DecoWallBaseDirt` | Dirt wall base |
| `DecoWallBaseGrass` | Grass wall base |
| `DecoWallBaseIce` | Ice wall base |
| `DecoWallSlope` | Wall on slope |
| `DecoWallSlopeBase` | Wall at slope bottom |
| `DecoWallSlopeBaseCurve` | Wall at slope bottom + turn |
| `DecoWallCurve` | Wall turning 90° |
| `DecoWallDiag` | Diagonal wall panel |
| `DecoWallTiltTransition` | Wall transitioning to banked angle |

### Loop / Arch Structures

Used to build loop tunnels and arch canopies around existing road blocks.

| Block name | Description |
|---|---|
| `DecoWallLoopStart` | Beginning of loop wall |
| `DecoWallLoopStartCurve` | Loop start with curve |
| `DecoWallLoopEnd` | End of loop wall |
| `DecoWallLoopOutStart` | Outer start of loop |
| `DecoWallLoopOutStartCurve` | Outer loop start + curve |
| `DecoWallArchSlope` | Arch on slope |
| `DecoWallArchSlopeBase` | Arch at slope base |
| `DecoWallArchSlopeBase<Material>` | Material variants (Dirt/Grass/Ice) |
| Dirt/Grass/Ice variants | Add suffix: `DecoWallLoop*Dirt`, `DecoWallLoop*Grass`, `DecoWallLoop*Ice` |

### Water Wall Variants

| Block name | Description |
|---|---|
| `DecoWallWaterBase` | Water-themed wall |
| `DecoWallWaterSlope` | Water wall on slope |
| `DecoWallWaterDiag` | Diagonal water wall |
| `DecoWallWaterBaseToTrackWallWater` | Transition to track wall |
| `DecoWallWaterSpecialBoost/Turbo/...` | Special-effect water walls |

---

## DecoPlatform (219) — Decorative Platform Tiles

Similar to Platform blocks but **purely decorative** — not intended as driveable surface.
Used for floating geometry, structural elements, and environmental framing.

| Block name | Description |
|---|---|
| `DecoPlatformBase` | Standard flat platform tile |
| `DecoPlatformBaseWithHole` | Base tile with opening |
| `DecoPlatformCurve` | Curved decorative platform |
| `DecoPlatformDiag` | Diagonal tile |
| `DecoPlatformSlope` | Sloped tile |
| `DecoPlatformSlopeBase` | Slope bottom tile |
| `DecoPlatformSlopeBaseCurve` | Slope base + turn |
| `DecoPlatformSlopeBaseToSlope` | Transition flat→slope angle |
| `DecoPlatformTiltTransition` | Flat → banked transition |
| `DecoPlatformTiltSwitchLeft/Right` | Banking switch |
| `DecoPlatformToDecoWall` | Join to DecoWall |
| `DecoPlatformToDecoWallCurve` | Join to DecoWall with curve |

---

## Canopy (15) — Overhead Arch / Tunnel

Canopy blocks create overhead structures above the track (archways, tunnels).
Two parts: **Center** (mid-span) and **End** (entry/exit of arch).

| Block name | Description |
|---|---|
| `CanopyCenterFlatBase` | Flat canopy mid-span base |
| `CanopyCenterFlatCurveIn` | Canopy curves inward (for corner) |
| `CanopyCenterFlatCurveOut` | Canopy curves outward |
| `CanopyEndFlatStraight` | Arch entry/exit, straight |
| `CanopyEndFlatCurveIn` | Arch entry, curving in |
| `CanopyEndFlatCurveOut` | Arch entry, curving out |
| `CanopyEndFlatCurveInFull` | Full arch entry, inner curve |
| `CanopyEndFlatCurveOutFull` | Full arch entry, outer curve |
| `CanopyEndFlatDiagIn/Out` | Diagonal arch entry/exit |
| `CanopyEndSlopeBase*` | Arch entry at slope base (curve variants) |

---

## Open Terrain / Zone Blocks

Open zone blocks define the **terrain shoulder** alongside roads — the "world" beyond the track edge.
They are **not driveable race surface** — cars go off-track if they reach these zones.

Four material variants: `OpenGrass` (114), `OpenDirt` (117), `OpenTech` (114), `OpenIce` (114).

### Zone Categories

| Suffix category | Blocks | Purpose |
|---|---|---|
| `OpenXxxRoad*` | RoadCurve, RoadStraight, RoadSlope etc. | Road embedded in open terrain (still raceable but with terrain shoulders) |
| `OpenXxxZone*` | ZoneBase, ZoneCurve, ZoneStraight, ZoneEndLeft/Right etc. | Pure terrain zone fill — not driveable |
| `OpenXxxHillsShort*` | HillsShortBase/Curve/Straight | Short hill cluster decoration |
| `OpenXxxRoadToZone*` | ToZoneCenter/Left/Right | Transition from road to terrain zone |
| `OpenDirtRoadToRoadInGrass*` | — | Dirt road embedded in grass terrain |

### Most Useful Zone Blocks

| Block name | Description |
|---|---|
| `OpenGrassZoneStraight` | Wide straight grassy terrain |
| `OpenGrassZoneCurve` | Curved grass terrain |
| `OpenGrassZoneEndLeft/Right` | Terrain ending at left or right edge |
| `OpenGrassRoadStraight` | Driveable road with grass shoulders |
| `OpenGrassRoadCurve` | Curve with grass shoulders |
| `OpenGrassRoadToZoneCenter` | Road narrowing to grass zone |
| `OpenDirtZoneStraight` | Dirt terrain fill |
| `OpenGrassHillsShortStraight` | Short hill cluster in straight layout |

> Use OpenGrass/Dirt zone blocks to create a natural-feeling environment outside the main track. They tile seamlessly and can fill large flat areas quickly.
