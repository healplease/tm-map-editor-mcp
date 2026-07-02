---
name: tm-map-building
description: Build or analyze Trackmania 2020 maps through the tm-map-editor MCP server (place_block, get_items, find_waypoints, get_block_info…). Use whenever the user asks to build/extend/decorate a TM track, analyze an existing map, or asks how blocks connect. Encodes rules verified against 30 official Nadeo campaign maps.
---

# Trackmania 2020 Map Building

Rules below were empirically verified on the first 15 maps of the official
Summer 2025 and Fall 2025 campaigns (~90 gates, hundreds of placements).
Deep dives: [references/orientation.md](references/orientation.md) (direction &
item math), [references/track-vocabulary.md](references/track-vocabulary.md)
(block piece kit), [references/route-patterns.md](references/route-patterns.md)
(official-map idioms), [references/reading-maps.md](references/reading-maps.md)
(context-safe map analysis), [references/scenery.md](references/scenery.md)
(decoration). Per-map study notes live in `research/official-maps/`, block
family lists in `mcp_server/knowledge/`.

## Coordinate system

- Grid X: east, 32 game units/step. Grid Z: south, 32 units/step.
  Grid Y: up, 8 units/step. **Ground = Y 9.** Standard map 48×40×48.
- Directions: `0=North(−Z) 1=East(+X) 2=South(+Z) 3=West(−X)`.

## The two orientation laws (memorize these)

1. **`direction` is OPPOSITE to travel/facing.** A gate crossed heading North
   is placed with `direction=2`. To place any gate: `direction = (travel_dir + 2) % 4`.
   Held on ~90/90 block gates in official maps. Only exception:
   `GateExpandable*` walls trigger both ways — direction unreliable.
2. **World faces = local faces rotated by `(direction + 2) % 4`.**
   `get_block_info` reports clips/spawn in the block's local (dir=0) frame.
   When placed at direction D, a local face F sits at world face
   `(F + D + 2) % 4`. (The MCP's `summary` field applies this rule.)

Blocks and items are SEPARATE systems: blocks snap to the grid
(`get_blocks_in_area`), items are free-placed meshes (`get_items`) with float
game-unit positions and pitch/yaw/roll. Waypoints (Start/Finish/Checkpoint/
Multilap) exist in BOTH forms — `find_waypoints` returns both, tagged
`source: block|item`. Item ↔ grid mapping: `grid_x = floor(x/32)`,
`grid_z = floor(z/32)`, **`block_y = floor(y/8) + 8`** (the +8 is required).

## Building workflow

1. `get_editor_status()` → if needed `switch_map()`; then `get_map_state()`
   on fresh maps or the census protocol from
   [references/reading-maps.md](references/reading-maps.md) on decorated ones.
2. Plan the route on paper first: waypoint skeleton (1 start, 2–6 checkpoints,
   1 finish), elevation arc, 2–4 signature moments (see route-patterns.md).
   Official maps are compact: routes live in a ~20×20 cell region and reuse
   vertical space (under/over crossings) rather than sprawling.
3. Place **one block, then verify** (`get_blocks_in_area` around it — cheaper
   than `get_map_state`). Derive the next coordinate from the verified last
   block. Never precompute long chains.
4. `get_block_info(name)` BEFORE placing any curve, slope, tilt, loop,
   converter, or unfamiliar block. Check `size` (footprint), per-face clips,
   then apply law #2 for your placement direction. Multi-cell blocks anchor at
   their min-corner (lowest x,y,z of the footprint); slopes anchor at the LOW
   corner.
5. Chain rule: the next block goes on the cell adjacent to an OPEN world face
   of the previous block, at the Y where that face's clip sits (slopes/tilts
   clip at anchor, anchor+1, +2… — see orientation.md tables).
6. `save_map()` only when the user asks, or at explicit milestones they agreed to.

### Hard-won gotchas

- Block names are case-sensitive; verify with `get_available_blocks()` or
  `mcp_server/knowledge/__all_blocks.txt`.
- "Placement failed" usually = occupied cell or a multi-cell footprint
  overlapping something. `remove_block()` first when replacing.
- `find_waypoints` may return phantom gates at (-1,0,-1) — those are
  free-placed (off-grid) blocks; ignore the coords, they are real but
  unlocatable via grid queries.
- Checkpoints come in per-surface AND per-geometry variants
  (`RoadTechCheckpointTiltLeft`, `PlatformTechCheckpointSlope2Left`,
  `RoadIceWithWallCheckpointLeft`, `RoadTechCheckpointSlopeDown`…). Keep the
  gate IN the flow of the section instead of flattening the track for it.
- There is currently **no place_item tool** — you can read items but only
  place blocks. When building, use block gates and block turbos
  (`<Surface>SpecialTurbo`, `RoadTechSpecialBoost`), which official maps use
  liberally too.

## What makes a track feel "official" (summary of 30 maps)

- **Short and dense**: 30–90 route blocks, one clear gimmick per map,
  scenery count 1×–10× block count.
- **Constant elevation play**: flat sections rarely exceed 4–5 cells; slopes,
  banked (tilt) corners, crest jumps, 1-Y ledge drops everywhere.
- **Surface storytelling**: 2–4 surfaces per map joined by converter blocks
  (`RoadTechToRoadDirt`, `PlatformTechToRoadTech`, `RoadTechToRoadIce`…),
  each surface used for what it does (ice slides, dirt drifts, plastic bounces).
- **Speed rhythm**: 2–4 turbo/boost pads right after the start and after slow
  corners; effect sections bracketed (boost in → reset wall out).
- **Checkpoints as flow markers** at natural gathering points (crest of a
  climb, exit of a bowl, mid-bank), never on awkward flats.
- **Scenery frames the line**: pillars under every elevated cell, canyon/mesa
  walls beside the route, light fences and chevron arcs pointing through
  corners. See scenery.md.
