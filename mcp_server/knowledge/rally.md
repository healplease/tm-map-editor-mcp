# Rally Road Blocks (71)

Two sub-families for rally-style aesthetics: **Castle Road** and **Rally Dirt (High/Low)**.

---

## RallyCastleRoad (stone/cobblestone road)

**Surface**: Stone castle cobblestones — medieval/historic aesthetic.
**Grip**: Similar to Tech. Used for rally stages set in castle environments.

### Core Shapes

| Block name | Description |
|---|---|
| `RallyCastleRoadStraight` | 1-block straight |
| `RallyCastleRoadCurve` | 90° turn |
| `RallyCastleRoadSlopeStart` | Uphill ramp start |
| `RallyCastleRoadSlopeEnd` | Ramp top |
| `RallyCastleRoadSlopeStraight` | Mid-slope straight |
| `RallyCastleRoadSlopeBase` | Slope bottom entry |
| `RallyCastleRoadSlopeUTop` | Hill crest |
| `RallyCastleRoadSlopeUBottom` | Valley bottom |
| `RallyCastleRoadSlopeUBottomInGround` | Underground valley |
| `RallyCastleRoadBranchCross` | 4-way intersection |

### Diagonal Variants

| Block name | Description |
|---|---|
| `RallyCastleRoadDiagLeftChicaneLeft/Right` | Diagonal chicane |
| `RallyCastleRoadDiagLeftStartCurve` | Diagonal start with curve |
| `RallyCastleRoadDiagLeftStartStraightX` | Diagonal start straight |
| `RallyCastleRoadDiagLeftStraightX` | Diagonal straight |
| `RallyCastleRoadDiagRight*` | Right-side variants (same pattern) |
| `RallyCastleRoadDiagSwitchCurve` | Diagonal direction switch |
| `RallyCastleRoadDiagSwitchStraightX` | Diagonal switch straight |

### Transitions Out

| Block name | Joins to |
|---|---|
| `RallyCastleRoadToOpen` | Open terrain |
| `RallyCastleRoadToRallyRoadDirtHigh` | Rally Dirt High |
| `RallyCastleRoadToRallyRoadDirtLow` | Rally Dirt Low |
| `RallyCastleRoadToRoadDirt` | RoadDirt |
| `RallyCastleRoadToRoadTech` | RoadTech |

### Decoration

| Block name | Description |
|---|---|
| `RallyCastleRoadStraightXCastleWallPillar` | Straight with a castle wall pillar |
| `RallyCastleWallArchX` | Castle arch wall |

---

## RallyRoadDirtHigh / RallyRoadDirtLow

**Surface**: Rally dirt road with high or low embankment walls.
**Grip**: Dirt-like. Used for cross-country rally stages with natural terrain walls.

The "High" variant has taller dirt banks; "Low" has shallower banks.

### Core Shapes

| Block name | Description |
|---|---|
| `RallyRoadDirtHighStraight` | Straight with high banks |
| `RallyRoadDirtHighCurve` | 90° turn with high banks |
| `RallyRoadDirtHighSlope` | Slope with high banks |
| `RallyRoadDirtHighSlopeBase` | Slope bottom |
| `RallyRoadDirtLowStraight` | Straight with low banks |
| `RallyRoadDirtLowCurve` | 90° turn with low banks |
| `RallyRoadDirtLowSlope` | Slope with low banks |
| `RallyRoadDirtLowSlopeBase` | Slope bottom |

### Transitions Between High and Low

| Block name | Description |
|---|---|
| `RallyRoadDirtHighToLowDownCurve` | High→Low banked transition, descending curve |
| `RallyRoadDirtHighToLowDownStraightX` | High→Low descending straight |
| `RallyRoadDirtHighToLowFlatStraightX` | High→Low flat straight |
| `RallyRoadDirtHighToLowUpCurve` | High→Low ascending curve |
| `RallyRoadDirtHighToLowUpStraightX` | High→Low ascending straight |
| `RallyRoadDirtLowToRoadDirtUpStraightX` | Low→RoadDirt ascending |
| `RallyRoadDirtHighToRoadDirtDownStraightX` | High→RoadDirt descending |
| `RallyRoadDirtHighXLowBridge` | Bridge with High above and Low below |

### Transitions to Open Terrain / Platform

| Block name | Description |
|---|---|
| `RallyRoadDirtHighToOpenDownStraightX` | → Open terrain (descending) |
| `RallyRoadDirtHighToOpenSlope` | → Open terrain (slope) |
| `RallyRoadDirtHighToPlatformDownStraightX` | → Platform (descending) |
| `RallyRoadDirtLowToOpenSlope` | → Open terrain |
| `RallyRoadDirtLowToOpenUpStraightX` | → Open terrain (ascending) |
| `RallyRoadDirtLowToPlatformUpStraightX` | → Platform (ascending) |

---

## Notes for Agents

- Rally road blocks are niche — use them for dedicated rally stages or medieval-themed maps.
- `RallyCastleRoadStraight` is the building-block equivalent of `RoadTechStraight` for castle stages.
- `RallyRoadDirtHigh/Low` blocks include the terrain bank *as part of the block* — they self-contain the side walls.
- Always pair with matching transition blocks when connecting to non-rally surfaces.
