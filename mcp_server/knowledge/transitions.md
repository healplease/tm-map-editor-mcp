# Surface Transition Blocks

When two different road surfaces meet, you **must** use a dedicated transition block —
you cannot place a `RoadTech` directly next to a `RoadDirt` without a seam block.

---

## How Transitions Work

A transition block occupies one grid cell. One end connects to surface A,
the other end connects to surface B.
The block name encodes the origin surface and the destination.

**Direction**: The block should face the direction of travel (same as a straight road).
When placing the reverse direction (B→A), just flip the direction 180°.

---

## Tech ↔ Dirt

| Block name | Description |
|---|---|
| `RoadTechToRoadDirt` | RoadTech → RoadDirt (travelling south or direction of choice) |
| `RoadDirtToRoadTech` | RoadDirt → RoadTech (reverse direction) |

These are the most commonly used transition blocks in mixed-surface maps.

---

## Tech ↔ Ice

| Block name | Description |
|---|---|
| `RoadTechToRoadIce` | RoadTech → RoadIce |
| `RoadIceToRoadTech` | RoadIce → RoadTech |

---

## Dirt ↔ Ice

| Block name | Description |
|---|---|
| `RoadDirtToRoadIce` | RoadDirt → RoadIce |
| `RoadIceToRoadDirt` | RoadIce → RoadDirt |

---

## Road ↔ Platform

Platform blocks have a different height profile than road blocks.
Use the matching `To/From` transition:

| Block name | Description |
|---|---|
| `PlatformTechToRoadTech` | PlatformTech → RoadTech |
| `PlatformTechToRoadTechDiagLeft` | PlatformTech → RoadTech via diagonal (left) |
| `PlatformTechToRoadTechDiagRight` | PlatformTech → RoadTech via diagonal (right) |
| `RoadTechToPlatformDirt` | RoadTech → PlatformDirt |
| `PlatformGrassToRoadTech` | PlatformGrass → RoadTech (verify with `get_available_blocks`) |

---

## Road ↔ DecoWall / Open Zone

| Block name | Description |
|---|---|
| `PlatformTechToDecoWall` | PlatformTech → DecoWall edge |
| `PlatformTechToDecoWallCurve` | PlatformTech → DecoWall + curve |
| `OpenGrassRoadToZoneCenter` | Road ends, transitions to open grass zone (centre) |
| `OpenGrassRoadToZoneLeft` | Road transitions to zone (left boundary) |
| `OpenGrassRoadToZoneRight` | Road transitions to zone (right boundary) |
| `OpenDirtRoadToZoneCenter` | Same for dirt zones |
| `OpenDirtRoadToRoadInGrass` | Dirt road surrounded by grass terrain |
| `OpenIceRoadToZoneCenter` | Ice road → ice zone |

Tilt and slope variants: all `OpenXxx*ToZone*` blocks also have `Slope` and `Tilt` suffixes
for use at grade changes. E.g. `OpenGrassRoadToZoneCenterSlope`.

---

## Water Transitions

| Block name | Description |
|---|---|
| `PlatformWaterBaseToRoadWater` | PlatformWater → RoadWater |
| `DecoWallWaterBaseToTrackWallWater` | DecoWall water → Track wall water |

---

## Rally ↔ Other Surfaces

| Block name | Description |
|---|---|
| `RallyCastleRoadToRoadTech` | Castle road → RoadTech |
| `RallyCastleRoadToRoadDirt` | Castle road → RoadDirt |
| `RallyCastleRoadToOpen` | Castle road → open terrain |
| `RallyCastleRoadToRallyRoadDirtHigh` | Castle road → Rally Dirt High |
| `RallyCastleRoadToRallyRoadDirtLow` | Castle road → Rally Dirt Low |
| `RallyRoadDirtHighToLow*` | Rally Dirt High ↔ Low (slope/curve variants) |
| `RallyRoadDirtHighToOpenDownStraightX` | Rally High → open terrain (descending) |
| `RallyRoadDirtHighToRoadDirtDownStraightX` | Rally High → RoadDirt (descending) |

---

## Placement Pattern

```
# Example: Tech track transitioning to Dirt
RoadTechStraight   (x=24, y=9, z=18, dir=2)   # last tech block
RoadTechToRoadDirt (x=24, y=9, z=19, dir=2)   # transition block
RoadDirtStraight   (x=24, y=9, z=20, dir=2)   # first dirt block
```

Always verify block names with `get_available_blocks()` before placing,
as not all theoretically possible transitions may be available in the current game version.
