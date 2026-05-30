# SnowRoad Blocks (49)

**Surface**: Snow/mountain road — the dedicated Snow environment road surface.
**Grip**: Low, similar to Ice but with a more grippy feel than pure RoadIce.
**Prefix**: `SnowRoad`
**Note**: This family uses `Slope2` and `Tilt2` naming (steeper slope/tilt angles than standard Road families).

---

## Core Shape Blocks

| Block name | Description |
|---|---|
| `SnowRoadStraight` | 1-block straight snow road |
| `SnowRoadCurve1` | Tight 90° turn |
| `SnowRoadCurve2` | Medium 90° turn |
| `SnowRoadCurve3` | Wide 90° turn |
| `SnowRoadSlopeBase` | Bottom of slope (flat → incline join) |

## Slope Blocks (`Slope2` = steeper angle)

| Block name | Description |
|---|---|
| `SnowRoadSlope2Base` | Steep slope bottom entry |
| `SnowRoadSlope2Start` | Steep slope start (version 1) |
| `SnowRoadSlope2Start2` | Steep slope start (version 2, alternate angle) |
| `SnowRoadSlope2Straight` | Mid-run steep slope |
| `SnowRoadSlope2End` | Steep slope top exit (version 1) |
| `SnowRoadSlope2End2` | Steep slope top exit (version 2) |
| `SnowRoadSlope2UTop` | Steep hill crest |
| `SnowRoadSlope2UBottom` | Steep valley bottom |
| `SnowRoadSlope2UBottomInGround` | Steep valley dipping underground |

## Banked / Tilted Sections (`Tilt2` = steeper banking)

The Snow family uses `Tilt2` — a more extreme bank angle than other road families.
Variants combine curve radius (1/2/3), direction (Left/Right/Out), and slope (Up/Down).

| Block name | Description |
|---|---|
| `SnowRoadTilt2Straight` | Banked straight |
| `SnowRoadTilt2Curve1` | Tight banked curve |
| `SnowRoadTilt2Curve1Out` | Tight banked curve, outer edge |
| `SnowRoadTilt2Curve1UpLeft` | Banked tight curve, ascending left |
| `SnowRoadTilt2Curve1UpRight` | Banked tight curve, ascending right |
| `SnowRoadTilt2Curve1DownLeft` | Banked tight curve, descending left |
| `SnowRoadTilt2Curve1DownRight` | Banked tight curve, descending right |
| `SnowRoadTilt2Curve2` | Medium banked curve |
| `SnowRoadTilt2Curve2Out` | Medium banked curve, outer edge |
| `SnowRoadTilt2Curve2UpLeft/UpRight/DownLeft/DownRight` | Medium banked + slope variants |
| `SnowRoadTilt2Curve3` | Wide banked curve |
| `SnowRoadTilt2Curve3Out` | Wide banked curve, outer edge |

## Tilt Transitions & Switches

| Block name | Description |
|---|---|
| `SnowRoadTilt2Transition1Left/Right` | Flat → banked transition (style 1), left or right |
| `SnowRoadTilt2Transition1UpLeft/UpRight` | Flat → banked + ascending |
| `SnowRoadTilt2Transition1DownLeft/DownRight` | Flat → banked + descending |
| `SnowRoadTilt2Transition2Left/Right` | Flat → banked transition (style 2) |
| `SnowRoadTilt2Transition2UpLeft/UpRight` | Style 2 + ascending |
| `SnowRoadTilt2Transition2UpLeftCurveIn` | Style 2 + ascending + curve |
| `SnowRoadTilt2Transition2DownLeft/DownRight` | Style 2 + descending |
| `SnowRoadTilt2Transition2DownLeftCurveIn/DownRightCurveIn` | Style 2 + descending + curve |
| `SnowRoadTilt2SwitchLeft` | Banking switches direction (left) |
| `SnowRoadTilt2SwitchLeftX2` | Banking switch, wider |
| `SnowRoadTilt2SwitchRight` | Banking switches direction (right) |
| `SnowRoadTilt2SwitchRightX2` | Banking switch, wider |

---

## Notes for Agents

- This family belongs to the **Snow environment** — use it when building Snow-themed maps.
- `Slope2` blocks are steeper than the `Slope` blocks in other families — plan your Y offsets accordingly (may need 2 Y levels per slope block instead of 1).
- `Tilt2` banking is more aggressive — ideal for mountain hairpins.
- No `Checkpoint`, `Start`, or `Finish` integrated blocks in this family. Use standalone `Gate*` objects or blocks from other families at the start/finish locations.
- The `Out` suffix on curve variants refers to the outer radius variant of a banked curve (wider arc on the outside).
