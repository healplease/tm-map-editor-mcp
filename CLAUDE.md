# CLAUDE.md — Instructions for AI Agents

You are controlling the **Trackmania 2020 Map Editor** through a set of MCP tools.
This file describes the coordinate system, block naming conventions, and best practices
for building maps programmatically.

---

## Available Tools

| Tool | Signature | Purpose |
|------|-----------|---------|
| `place_block` | `(block_name, x, y, z, direction=0)` | Place one block |
| `remove_block` | `(x, y, z)` | Remove block(s) at a position |
| `get_available_blocks` | `()` | List all valid block names |
| `get_map_state` | `()` | Get dimensions + every placed block |
| `save_map` | `()` | Save the current map |
| `get_block_info` | `(block_name, direction=None)` | Footprint, connection clips, spawn data |
| `list_maps` | `()` | List *.Map.Gbx files in the Maps folder |
| `switch_map` | `(map_path, save_first=False)` | Open another map in the editor (discards unsaved changes unless `save_first`) |
| `get_editor_status` | `()` | Editor open? Current map? Switch progress? |
| `find_waypoints` | `()` | Locate Start / Finish / Checkpoint / multilap gates |
| `get_blocks_in_area` | `(x_min, y_min, z_min, x_max, y_max, z_max, name_contains=None, limit=500, offset=0)` | Blocks inside a bounding box, filtered + paginated |
| `get_items` | `(x_min…z_max=None, name_contains=None, waypoints_only=False, limit=500, offset=0)` | Anchored objects (items): item waypoint gates, boost items, scenery props |
| `actualize_knowledge` | `()` | Compare knowledge base vs. live block list |

`list_maps`, `switch_map`, and `get_editor_status` work from any game state — the
editor does not need to be open. After `switch_map`, call `get_map_state` before
placing anything on the new map.

On large/decorated maps, avoid a full `get_map_state` (it can exceed context limits).
Use `find_waypoints` to locate the track, then `get_blocks_in_area` around those
points with a `name_contains` filter and pagination.

---

## Coordinate System

```
      Y (up, 8 units/step)
      │
      │    Z (south, 32 units/step)
      │   /
      │  /
      │ /
      └────── X (east, 32 units/step)
```

- **X / Z**: horizontal plane. Each integer step = 32 game units.
- **Y**: vertical. Each integer step = 8 game units. **Y = 9 is the default ground level** for a standard 40-block-high map. Anything below 9 is underground; above 9 is in the air.
- All coordinates are non-negative integers.

### Direction Enum

| Value | Name  | Block "front" faces |
|-------|-------|---------------------|
| 0     | North | −Z direction         |
| 1     | East  | +X direction         |
| 2     | South | +Z direction         |
| 3     | West  | −X direction         |

Road blocks extend along their facing axis. A `RoadTechStraight` with `direction=0`
(North) occupies X=n, Z=n…n+1 (i.e., it runs along Z). Use `direction=1` (East)
to make it run along X instead.

**Two orientation laws (verified on 30 official campaign maps):**

1. `direction` is OPPOSITE to travel/facing. A gate crossed heading North is
   placed with `direction=2`; in general `direction = (travel + 2) % 4`.
   (Exception: `GateExpandable*` walls are bidirectional.)
2. `get_block_info` reports clips in the local dir=0 frame; a block placed at
   direction D exposes local face F at world face `(F + D + 2) % 4`.

Items are separate from grid blocks (free-placed, float game-unit positions).
Item → grid mapping: `grid_x = floor(x/32)`, `grid_z = floor(z/32)`,
`block_y = floor(y/8) + 8` (note the +8).

**Before building or analyzing a map, load the `tm-map-building` skill**
(`.claude/skills/tm-map-building/`) — verified connection math, piece
vocabulary, and route patterns distilled from Official Summer/Fall 2025 maps
01–15. Raw per-map analyses live in `research/official-maps/`.

---

## Block Naming Conventions

Block names are **case-sensitive** internal IDs used by the game engine.

### Road (Tech / Stadium surface)

| Name | Description |
|------|-------------|
| `RoadTechStraight` | Straight road, 1 block long |
| `RoadTechStraightX2` | Straight road, 2 blocks long |
| `RoadTechStraightX4` | Straight road, 4 blocks long |
| `RoadTechCurve1` | Tight 90° curve |
| `RoadTechCurve2` | 90° curve (medium radius) |
| `RoadTechCurve3` | 90° curve (large radius) |
| `RoadTechSlope2Start` | Uphill ramp start |
| `RoadTechSlope2End` | Uphill ramp end (top) |
| `RoadTechSlope2Straight` | Straight slope section |
| `RoadTechTiltStraight` | Banked (tilted) straight |
| `RoadTechTiltTransition1UpLeft` | Enter a left bank |
| `RoadTechDiagRightLoop6X` | Half-loop (pair two = full loop) |

### Road (Dirt surface)

| Name | Description |
|------|-------------|
| `RoadDirtStraight` | Straight dirt road |
| `RoadDirtCurve2` | 90° dirt curve |
| `RoadDirtSlope2Start` | Dirt ramp start |
| `RoadDirtSlope2End` | Dirt ramp end |
| `RoadDirtBankLeft` | Banked dirt, left |
| `RoadDirtBankRight` | Banked dirt, right |

### Special / Gameplay

| Name | Description |
|------|-------------|
| `RoadTechStart` | Mandatory start gate (place first) |
| `RoadTechFinish` | Mandatory finish gate |
| `RoadTechCheckpoint` | Checkpoint gate |
| `RoadTechMultilap` | Multilap gate |

### Platform / Decoration

| Name | Description |
|------|-------------|
| `PlatformTechSlope2Start` | Sloped platform surface |
| `PlatformTechFloor` | Flat platform floor tile |
| `DecoHill` | Decorative hill |

> **Tip:** Call `get_available_blocks()` for the full current list.

---

## Map Building Workflow

1. **Check the state** — call `get_map_state()` first to know map dimensions and what is already placed.
2. **Plan before placing** — sketch the route mentally. Roads link via their endpoints; make sure adjacent blocks share a face.
3. **Start with mandatory blocks** — every valid TM map needs exactly one Start gate (e.g. `RoadTechStart`) and one Finish gate (e.g. `RoadTechFinish`); lap maps use `RoadTechMultilap` plus at least one checkpoint.
4. **Build incrementally** — place 3–5 blocks, then call `get_map_state()` to verify positions before continuing.
5. **Save often** — call `save_map()` periodically.

### Example: straight road segment

```
place_block("RoadTechStart",    5, 9,  5, direction=0)
place_block("RoadTechStraight", 5, 9,  6, direction=0)
place_block("RoadTechStraight", 5, 9,  7, direction=0)
place_block("RoadTechStraight", 5, 9,  8, direction=0)
place_block("RoadTechFinish",   5, 9,  9, direction=0)
```

### Example: 90° left turn after a straight

After a road heading North (direction=0, running along +Z), to turn left (West):
- Place a `RoadTechCurve2` at the end of the straight with `direction=3` (West)
- Continue with roads at `direction=3` (West, running along −X)

---

## Common Mistakes

- **Wrong Y level**: Placing at Y=0 or Y=1 puts blocks underground. Use Y=9 for ground.
- **Mismatched directions**: A curve must connect two roads that share an endpoint.
- **Block not found error**: The block name is case-sensitive. Use `get_available_blocks()` to confirm.
- **Overlapping blocks**: TM's editor may refuse or silently reject blocks placed where another already exists. Call `remove_block()` first if you want to replace.

---

## Error Handling

If a tool returns an error:
- `"Not in editor"` → Trackmania's map editor must be open before using tools.
- `"Block not found: XYZ"` → The block name is invalid. Call `get_available_blocks()`.
- `"Placement failed"` → Coordinates may be out of bounds or the spot is already occupied.
- `"Not connected to Trackmania"` → The Openplanet plugin isn't loaded or the game is closed.
