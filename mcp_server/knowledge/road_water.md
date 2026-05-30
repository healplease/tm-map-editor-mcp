# RoadWater Blocks (30)

**Surface**: Water-channel / aquatic tarmac.
**Grip**: Normal (same as Tech). Purely aesthetic — water visual running alongside or under the road.
**Prefix**: `RoadWater`
**Count**: 30 blocks — much smaller family than other road types.

---

## Available Blocks

| Block name | Description |
|---|---|
| `RoadWaterCheckpoint` | Checkpoint on water road |
| `RoadWaterCurve` | 90° curve |
| `RoadWaterFinish` | Finish gate |
| `RoadWaterMultilap` | Multilap gate |
| `RoadWaterSlope` | Slope segment |
| `RoadWaterSlopeBase` | Slope bottom |
| `RoadWaterSlopeEnd` | Slope top |
| `RoadWaterSlopeStart` | Uphill entry |
| `RoadWaterSlopeStraight` | Mid-slope straight |
| `RoadWaterStart` | Start gate |
| `RoadWaterStraight` | 1-block straight |

> This family has a small selection. It lacks full Tilt/Diag/Branch/Special variants.
> Use `get_available_blocks()` and filter by `RoadWater` for the exact current list.

---

## Notes for Agents

- Primarily used for aquatic/canal aesthetic maps.
- No grip penalty vs Tech — safe to use for competitive sections.
- Limited shape variety — combine with `PlatformWater` and `DecoWallWater*` for a complete water-theme level.
- `PlatformWaterBaseToRoadWater` is the transition block connecting PlatformWater to RoadWater.
