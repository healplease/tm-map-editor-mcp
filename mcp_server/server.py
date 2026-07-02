"""server.py — Trackmania Map Editor MCP Server

Exposes tools to AI agents:
  place_block, remove_block, get_available_blocks, get_map_state, save_map,
  get_block_info, list_maps, switch_map, get_editor_status, find_waypoints,
  get_blocks_in_area, actualize_knowledge

Connects to the Openplanet plugin running inside Trackmania via a local TCP
socket on 127.0.0.1:9000.  Each command is a newline-delimited JSON object;
each response is a newline-delimited JSON object.

Run with:
    uv run server.py
    uv run mcp dev server.py   # with MCP Inspector UI
"""

from __future__ import annotations

import asyncio
import json
import logging
import pathlib
import re
import sys
import uuid
from contextlib import asynccontextmanager
from dataclasses import dataclass, field
from typing import Any

KNOWLEDGE_DIR = pathlib.Path(__file__).parent / "knowledge"

from mcp.server.fastmcp import FastMCP
from mcp.types import PromptMessage, TextContent

# ---------------------------------------------------------------------------
# Logging — always write to stderr so stdout is clean for stdio MCP transport
# ---------------------------------------------------------------------------
logging.basicConfig(
    level=logging.INFO,
    stream=sys.stderr,
    format="%(asctime)s  %(levelname)-8s  %(message)s",
    datefmt="%H:%M:%S",
)
log = logging.getLogger("tm-map-editor-mcp")

# ---------------------------------------------------------------------------
# Game connection settings
# ---------------------------------------------------------------------------
GAME_HOST = "127.0.0.1"
GAME_PORT = 9000
CONNECT_TIMEOUT = 5.0   # seconds to wait for initial connection
CMD_TIMEOUT = 10.0      # seconds to wait for a response from the game

# ---------------------------------------------------------------------------
# GameClient — wraps the asyncio streams to the Openplanet plugin
# ---------------------------------------------------------------------------

@dataclass
class GameClient:
    reader: asyncio.StreamReader
    writer: asyncio.StreamWriter
    _lock: asyncio.Lock = field(default_factory=asyncio.Lock)

    async def command(
        self,
        action: str,
        params: dict[str, Any] | None = None,
        timeout: float = CMD_TIMEOUT,
    ) -> dict[str, Any]:
        """
        Send a command to the game and await the response.
        Raises RuntimeError if the game returns success=false or if the
        connection times out.
        """
        async with self._lock:
            cmd_id = str(uuid.uuid4())
            payload = json.dumps({"id": cmd_id, "action": action, "params": params or {}}) + "\n"

            self.writer.write(payload.encode())
            await self.writer.drain()

            deadline = asyncio.get_running_loop().time() + timeout
            while True:
                remaining = deadline - asyncio.get_running_loop().time()
                if remaining <= 0:
                    raise RuntimeError(
                        f"Timed out waiting for response to '{action}' "
                        f"(>{timeout}s). Is the game still running?"
                    )
                try:
                    raw = await asyncio.wait_for(self.reader.readline(), timeout=remaining)
                except asyncio.TimeoutError as exc:
                    raise RuntimeError(
                        f"Timed out waiting for response to '{action}' "
                        f"(>{timeout}s). Is the game still running?"
                    ) from exc

                if not raw:
                    # Plugin reloaded or game closed — mark this client dead so
                    # the next tool call reconnects automatically.
                    self.writer.close()
                    raise RuntimeError(
                        "Game connection closed (plugin reload or game restart?). "
                        "Retry the call — the server reconnects automatically."
                    )

                response = json.loads(raw.decode().strip())

                # Skip stale replies to commands that previously timed out —
                # match strictly on our command id.
                if response.get("id") != cmd_id:
                    log.warning("Discarding stale response (id mismatch) for '%s'", action)
                    continue

                if not response.get("success"):
                    raise RuntimeError(response.get("error", "Unknown error from game"))

                return response.get("data", {})

    async def close(self) -> None:
        try:
            self.writer.close()
            await self.writer.wait_closed()
        except Exception:
            pass


# ---------------------------------------------------------------------------
# Module-level client reference (set during lifespan, used by tools)
# ---------------------------------------------------------------------------
_game: GameClient | None = None


async def _connect() -> GameClient | None:
    """Try to open a fresh TCP connection to the plugin. Returns None on failure."""
    try:
        reader, writer = await asyncio.wait_for(
            asyncio.open_connection(GAME_HOST, GAME_PORT, limit=4 * 1024 * 1024),
            timeout=CONNECT_TIMEOUT,
        )
        return GameClient(reader=reader, writer=writer)
    except (OSError, asyncio.TimeoutError):
        return None


async def _require_game() -> GameClient:
    """Return a live GameClient, reconnecting if the plugin was reloaded
    or the game restarted since the last successful command."""
    global _game
    if _game is not None and not _game.writer.is_closing():
        return _game
    if _game is not None:
        await _game.close()
    _game = await _connect()
    if _game is None:
        raise RuntimeError(
            "Not connected to Trackmania. "
            "Make sure the game is open with the 'TM Map Editor MCP' "
            "Openplanet plugin loaded and running (listens on 127.0.0.1:9000)."
        )
    log.info("(Re)connected to Trackmania.")
    return _game


# ---------------------------------------------------------------------------
# FastMCP server with lifespan (manages the TCP connection)
# ---------------------------------------------------------------------------

@asynccontextmanager
async def _lifespan(server: FastMCP):
    global _game
    log.info("Connecting to Trackmania at %s:%d …", GAME_HOST, GAME_PORT)
    try:
        reader, writer = await asyncio.wait_for(
            asyncio.open_connection(GAME_HOST, GAME_PORT, limit=4 * 1024 * 1024),  # 4 MB
            timeout=CONNECT_TIMEOUT,
        )
        _game = GameClient(reader=reader, writer=writer)
        log.info("Connected to Trackmania map editor.")
    except (OSError, asyncio.TimeoutError) as exc:
        log.warning(
            "Could not connect to Trackmania (%s). "
            "Tools will return errors until the game is available.",
            exc,
        )
        _game = None

    try:
        yield
    finally:
        if _game is not None:
            await _game.close()
            _game = None
            log.info("Disconnected from Trackmania.")


mcp = FastMCP(
    "tm-map-editor",
    instructions=(
        "Tools for building Trackmania 2020 maps in the in-game Map Editor. "
        "Blocks are placed on a 3D integer grid where X/Z steps are 32 game units "
        "and Y steps are 8 game units. Ground level is Y=9 for a standard map. "
        "Directions: 0=North (−Z), 1=East (+X), 2=South (+Z), 3=West (−X). "
        "Always call get_available_blocks() first to confirm valid block names."
    ),
    lifespan=_lifespan,
)


# ---------------------------------------------------------------------------
# Prompt: map_building_guide
# Agents should call this before starting any map-building session to load
# the coordinate system, block naming rules, and recommended workflow.
# ---------------------------------------------------------------------------

_GUIDE = """\
# Trackmania 2020 Map Editor — Agent Guide

## Knowledge Base
A full block knowledge base is stored in the `knowledge/` folder (17 .md files covering
all ~3789 game blocks by family). Before placing any unusual or surface-specific block,
read the relevant KB file to confirm the exact name and connection rules.
Key files: road_tech.md, road_dirt.md, platforms.md, transitions.md, deco_scenery.md, gates.md.

## Defaults (apply unless user says otherwise)
- **Start block**: `RoadTechStart`
- **Finish block**: `RoadTechFinish`
- **Default travel direction**: North (direction=0). The car travels in the −Z direction.
  All blocks should be laid out heading North by default, so Z decreases as the track progresses.
- **Ground level**: Y=9. Start blocks a few units higher (Y=11–13) when the route includes
  downhill sections or banked curves that need vertical clearance below.

## Reading Large Maps
Decorated maps can hold thousands of blocks — a full get_map_state() may be enormous.
Preferred workflow on an existing map:
1. `find_waypoints()` — locate Start / Finish / Checkpoint / StartFinish (multilap) gates.
2. `get_blocks_in_area(x_min, y_min, z_min, x_max, y_max, z_max)` — query around a waypoint
   and expand outward. Filter with `name_contains` (e.g. "Road") to skip scenery, and use
   `limit`/`offset` to paginate (`has_more` tells you when to continue).
Reserve `get_map_state()` for small or freshly-started maps.

## Switching Maps
- `list_maps()` shows every *.Map.Gbx in the user's Maps folder (works from any game state).
- `switch_map(map_path)` closes the current editor session and opens another map; it blocks
  until the new map is loaded. **Unsaved changes are discarded** unless `save_first=True`.
- `get_editor_status()` reports whether the editor is open, the current map, and switch progress.
- After a switch, always call `get_map_state()` before placing anything — coordinates from the
  previous map are meaningless.

## Coordinate System
- X increases East, Z increases South. Each step = 32 game units.
- Y increases upward. Each step = 8 game units. Y=9 = ground.
- **Do not pre-calculate long chains of coordinates.** Derive each next position from
  the verified position of the last placed block only.

## Direction Enum
| Value | Name  | Meaning for road blocks |
|-------|-------|------------------------|
|   0   | North | block runs along Z, car travels −Z |
|   1   | East  | block runs along X, car travels +X |
|   2   | South | block runs along Z, car travels +Z |
|   3   | West  | block runs along X, car travels −X |

**Gates (Start/Finish/Checkpoint):** direction = the direction the car *approaches from*
(opposite of travel). Car going North (−Z) → gate direction = 2 (South).
Default travel is North → default gate direction = 2.

## Required Workflow — ONE BLOCK AT A TIME

### Step-by-step process
1. **get_map_state()** — check existing blocks and take note of the last placed block's position.
2. **get_block_info(block_name)** — for any curve, slope, transition, or unfamiliar block,
   call this BEFORE placing to confirm footprint, connection faces, and spawn direction.
3. Place **one block**. That's it — one call to place_block().
4. **get_map_state()** — verify the block appeared at the expected position.
5. If wrong or missing: remove_block() and retry.
6. Move to the next block and repeat from step 3.

### Critical rules
- Place **one block per step**. Never batch multiple placements before verifying.
- Derive the next coordinate from the *verified* position of the last block — never guess ahead.
- For curves, slopes, transitions and tilt blocks: call **get_block_info** first, every time.
- Do **not** call save_map() during a session — the user validates and saves manually.
- When in doubt about what the user wants (turn type, transition style, etc.), **ask the user**
  before placing anything.

## get_block_info — How to Use It

`get_block_info(block_name)` returns live geometry data from the game engine:

- **size** `{x, y, z}`: how many grid cells the block occupies (footprint).
  A 1×1 block has size.x=1, size.z=1. A wide curve may have size.x=3, size.z=3.
- **clips_north/east/south/west**: number of road connection faces on each side
  (in the default dir=0 frame). A face with clips > 0 is an open connection.
- **spawn** `{x, y, z, yaw}`: car entry point in block-local game units (dir=0 frame).
  yaw encodes entry heading: 0 ≈ North, π/2 ≈ West, π ≈ South, 3π/2 ≈ East.
- **units**: per-cell clip data showing exactly which cells carry each connection.

### Reading clip faces for a given placement direction
When placed with direction D, rotate each face:
  `actual_face = (local_face + D) % 4`  where N=0, E=1, S=2, W=3.

Example — a Curve1 with `clips_south=1, clips_east=1` placed at dir=0:
  - Entry from South (actual face 2), exit to East (actual face 1).
  - Car enters from +Z, exits to +X → that is a right turn when heading North.
  Place it at dir=1 to rotate: entry face becomes (2+1)%4=3=West, exit (1+1)%4=2=South.

### Exit coordinate after a single-cell block
- clips_north active → next block at (x, y, z−1)
- clips_east  active → next block at (x+1, y, z)
- clips_south active → next block at (x, y, z+1)
- clips_west  active → next block at (x−1, y, z)

For multi-cell blocks use the units[] array to find which cell holds the exit clip,
then apply the same offset from that cell's position.

## Turns
- **90° corner** (sharp): one `RoadTechCurve1` block. Changes travel direction by 90°.
- **180° hairpin**: two sequential `RoadTechCurve1` blocks.
- **Gentle curve**: `RoadTechCurve2` (medium) or `RoadTechCurve3` (wide).
- **Always call get_block_info on a curve block before placing it.** The clips tell you
  which faces connect and therefore which direction value gives you the turn you want.
- If the user says "sharp turn" without specifying hairpin or corner, ask them which they want.

## Slopes (confirmed empirical rules)
These rules apply to `PlatformTech*Slope2*` blocks (and equivalents for other surfaces):

- **`Slope2End`** is placed at the **top** of a downhill section (where the flat
  run *ends* and the car begins to descend). Y is highest here.
- **`Slope2Straight`** is the middle section. Y drops by 1 per block (8 game units).
- **`Slope2Start`** is placed at the **bottom** of a downhill (where the slope surface
  *starts* as you climb back up; where the car lands after descending). Y is lowest here.

For a car driving **downhill** (North, −Z):
  1. `PlatformTechSlope2End` at Y=12 — top of descent, Z=n
  2. `PlatformTechSlope2Straight` at Y=10, Z=n−1  (drops 2Y from End)
  3. `PlatformTechSlope2Straight` at Y=9, Z=n−2   (drops 1Y per straight)
  4. `PlatformTechSlope2Start` at Y=9, Z=n−3       (bottom, flat run resumes)

**Confirmed**: Slope2End drops 2Y between itself and the first Straight.
Each additional Straight drops 1Y. Slope2Start is at the same Y as the last Straight.

## Banked (Tilt) Transitions (confirmed empirical rules)
These rules apply to `RoadDirt*TiltTransition*` (and similar) blocks:

- **`TiltTransition1UpLeft`**: *enter* a left-banked section. The left side of the road
  rises. Place this immediately before the banked straight/checkpoint.
- **`TiltTransition1UpRight`** (NOT DownLeft): *exit* a left-banked section. The right
  side rises back to level. Place this immediately after the last banked block.
- **`TiltTransition1UpRight` in reverse** (dir+2) is NOT the same as `TiltTransition1DownLeft`.
  `DownLeft`/`DownRight` variants are slope+bank combos, not flat bank transitions.

Summary for a left-banked section heading North:
  1. `RoadDirtTiltTransition1UpLeft`   — enter bank
  2. `RoadDirtCheckpointTiltLeft`      — banked checkpoint (or banked straight)
  3. `RoadDirtTiltTransition1UpRight`  — exit bank (NOT DownLeft)

## Surface Transitions
When crossing from one surface to another, you have options — if the user has not specified,
**ask them** which style they prefer:

1. **Transition block** (default/safe): Use the dedicated join block, e.g. `RoadTechToRoadDirt`.
   This is one block that blends both surfaces. Works in both directions when rotated 180°.
2. **Drop transition** (no extra block): Simply place the next surface block one grid unit
   lower (Y−1) adjacent to the last road block. The car hops down. No transition block needed.

Common transition block names:
- Road tech → dirt: `RoadTechToRoadDirt`
- Platform tech → road tech: `PlatformTechToRoadTech`

## Common Block Names
| Name | Description |
|------|-------------|
| RoadTechStart | Start gate (mandatory) |
| RoadTechFinish | Finish gate (mandatory) |
| RoadTechCheckpoint | Checkpoint gate |
| RoadTechStraight | Straight, 1 block |
| RoadTechCurve1 | Tight 90° corner |
| RoadTechCurve2 | Medium 90° curve |
| RoadTechCurve3 | Wide 90° curve |
| RoadTechToRoadDirt | Tech-to-dirt transition |
| RoadDirtStraight | Straight dirt road |
| RoadDirtCurve3 | Wide dirt curve |
| RoadDirtCurve4 | Very wide dirt curve |
| RoadDirtCheckpoint | Dirt checkpoint |
| RoadDirtTiltTransition1UpLeft | Enter left-banked dirt |
| RoadDirtTiltTransition1UpRight | Exit left-banked dirt |
| RoadDirtCheckpointTiltLeft | Banked dirt checkpoint |
| PlatformTechSlope2End | Top of a downhill slope |
| PlatformTechSlope2Straight | Middle slope section |
| PlatformTechSlope2Start | Bottom of a downhill slope |
| PlatformTechCheckpointSlope2Down | Checkpoint on downhill slope |
| PlatformTechToRoadTech | Platform-to-road transition |
| DecoHillSlope2Straight | Decorative grass hill (scenery only) |

## Common Mistakes
- **Wrong Y**: Ground is Y=9. Underground = Y<9. Elevated = Y>9.
- **Wrong gate direction**: direction = car approaches FROM (opposite of travel direction).
- **Block not found**: Names are case-sensitive. Use get_available_blocks() or the KB to verify.
- **Overlapping blocks**: Call remove_block() first if replacing.
- **Curve anchor**: The placement coord is the block's entry corner, NOT the geometric centre.
  For a 3×3 curve, the other two cells extend in the directions of the connection faces.
- **Skipping get_block_info**: Never place a curve, slope, or tilt block without calling
  get_block_info first. It takes one call and prevents wasted placements.
- **Coordinate drift**: Never pre-calculate more than one step ahead. Always verify first.
"""


@mcp.prompt()
def map_building_guide() -> list[PromptMessage]:
    """Load the complete coordinate system, block naming rules, direction conventions,
    and recommended workflow for building Trackmania 2020 maps with this MCP server.
    Call this at the start of every map-building session."""
    return [
        PromptMessage(
            role="user",
            content=TextContent(type="text", text=_GUIDE),
        )
    ]


# ---------------------------------------------------------------------------
# Tool: place_block
# ---------------------------------------------------------------------------

@mcp.tool()
async def place_block(
    block_name: str,
    x: int,
    y: int,
    z: int,
    direction: int = 0,
) -> dict[str, Any]:
    """Place a block in the Trackmania map editor at the given grid position.

    Args:
        block_name: Internal block ID, e.g. "RoadTechStraight".
                    Call get_available_blocks() for the full list.
        x:          Grid X coordinate (each step = 32 game units, east).
        y:          Grid Y coordinate (each step = 8 game units, up).
                    Y=9 is the default ground level.
        z:          Grid Z coordinate (each step = 32 game units, south).
        direction:  Facing direction: 0=North(−Z), 1=East(+X), 2=South(+Z), 3=West(−X).
                    For RoadTechStart / RoadTechFinish this is the direction the car
                    *approaches from* (opposite of the direction of travel).
                    Default is 0 (North).

    Returns:
        A dict confirming the placed block's name and final position.
    """
    game = await _require_game()
    return await game.command(
        "place_block",
        {"block_name": block_name, "x": x, "y": y, "z": z, "direction": direction},
    )


# ---------------------------------------------------------------------------
# Tool: remove_block
# ---------------------------------------------------------------------------

@mcp.tool()
async def remove_block(x: int, y: int, z: int) -> dict[str, Any]:
    """Remove the block(s) at the given grid coordinates.

    The plugin will attempt removal in all four directions so you do not
    need to know the original facing of the block.

    Args:
        x: Grid X coordinate.
        y: Grid Y coordinate.
        z: Grid Z coordinate.

    Returns:
        A dict confirming the coordinates that were cleared.
    """
    game = await _require_game()
    return await game.command("remove_block", {"x": x, "y": y, "z": z})


# ---------------------------------------------------------------------------
# Tool: get_available_blocks
# ---------------------------------------------------------------------------

@mcp.tool()
async def get_available_blocks() -> dict[str, Any]:
    """Return the list of valid block names that can be placed in the editor.

    Block names are case-sensitive internal IDs used by the game engine.
    Always verify a name with this tool before calling place_block.

    Returns:
        A dict with a "blocks" array of name strings and a "count" integer.
    """
    game = await _require_game()
    return await game.command("get_available_blocks")


# ---------------------------------------------------------------------------
# Tool: get_map_state
# ---------------------------------------------------------------------------

@mcp.tool()
async def get_map_state() -> dict[str, Any]:
    """Return the current map state: grid dimensions and every placed block.

    Use this to understand the existing layout before placing new blocks,
    or to verify that previous placements succeeded.

    Returns:
        A dict containing:
          - map_size: {x, y, z} grid dimensions
          - block_count: total number of blocks in the map
          - blocks: array of {name, x, y, z, direction} objects
    """
    game = await _require_game()
    return await game.command("get_map_state")


# ---------------------------------------------------------------------------
# Tool: find_waypoints
# ---------------------------------------------------------------------------

@mcp.tool()
async def find_waypoints() -> dict[str, Any]:
    """Find all gameplay gates in the current map — Start, Finish, Checkpoint,
    StartFinish (multilap) — whether placed as grid BLOCKS or as anchored ITEMS.

    Many maps (including official campaign maps) use item-based checkpoints and
    finishes, so always check the `source` field.

    Much cheaper than get_map_state on decorated maps — use this first to
    locate the track, then query its surroundings with get_blocks_in_area /
    get_items.

    Returns:
        A dict with:
          - waypoints: array of gate entries.
            source="block": {name, x, y, z, direction, waypoint_type, source}
              with x/y/z in grid coords.
            source="item": {name, x, y, z, grid_x, grid_y, grid_z, yaw, pitch,
              roll, waypoint_type, source} with x/y/z in float game units and
              grid_* the enclosing grid cell.
          - count: number of waypoints found
    """
    game = await _require_game()
    return await game.command("find_waypoints")


# ---------------------------------------------------------------------------
# Tool: get_blocks_in_area
# ---------------------------------------------------------------------------

@mcp.tool()
async def get_blocks_in_area(
    x_min: int,
    y_min: int,
    z_min: int,
    x_max: int,
    y_max: int,
    z_max: int,
    name_contains: str | None = None,
    limit: int = 500,
    offset: int = 0,
) -> dict[str, Any]:
    """Return the blocks inside an inclusive 3D bounding box.

    Use this instead of get_map_state on large/decorated maps: query around a
    known point (e.g. a waypoint from find_waypoints) and expand or paginate
    as needed.

    Args:
        x_min, y_min, z_min: Lower corner of the box (inclusive, grid coords).
        x_max, y_max, z_max: Upper corner of the box (inclusive). Swapped
                             bounds are normalized automatically.
        name_contains:       Optional case-insensitive substring filter on the
                             block name, e.g. "RoadTech" or "Checkpoint".
        limit:               Max blocks to return per call (default 500).
        offset:              Skip the first N matches — combine with limit to
                             page through large results.

    Returns:
        A dict with:
          - blocks: array of {name, x, y, z, direction}
          - returned: number of blocks in this page
          - total_matching: total matches in the box (across all pages)
          - has_more: True if another page exists (pass offset += returned)
    """
    game = await _require_game()
    params: dict[str, Any] = {
        "x_min": x_min, "y_min": y_min, "z_min": z_min,
        "x_max": x_max, "y_max": y_max, "z_max": z_max,
        "limit": limit, "offset": offset,
    }
    if name_contains:
        params["name_contains"] = name_contains
    return await game.command("get_blocks_in_area", params)


# ---------------------------------------------------------------------------
# Tool: get_items
# ---------------------------------------------------------------------------

@mcp.tool()
async def get_items(
    x_min: int | None = None,
    y_min: int | None = None,
    z_min: int | None = None,
    x_max: int | None = None,
    y_max: int | None = None,
    z_max: int | None = None,
    name_contains: str | None = None,
    waypoints_only: bool = False,
    limit: int = 500,
    offset: int = 0,
) -> dict[str, Any]:
    """Return anchored objects (ITEMS) placed in the map — separate from grid
    blocks. Items include waypoint gates (item checkpoints/finishes), gameplay
    effect items (boosts, reactor pads, no-engine zones), and scenery props.

    Items are placed freely (not grid-snapped): positions are float game units.
    Each entry also carries grid_x/grid_y/grid_z — the enclosing grid cell
    (x÷32, y÷8, z÷32) — so they can be correlated with block coordinates.

    Args:
        x_min..z_max:   Optional inclusive bounding box in GRID coords (same
                        frame as get_blocks_in_area). Applied only when all six
                        are given.
        name_contains:  Case-insensitive substring filter on the item model ID.
        waypoints_only: Only return items with a waypoint type
                        (Start/Finish/Checkpoint/StartFinish).
        limit:          Max items per call (default 500).
        offset:         Skip the first N matches (pagination).

    Returns:
        A dict with:
          - items: array of {name, x, y, z, grid_x, grid_y, grid_z, yaw, pitch,
            roll[, waypoint_type]} (waypoint_type present only on gate items)
          - returned, total_matching, has_more: pagination info
    """
    game = await _require_game()
    params: dict[str, Any] = {"limit": limit, "offset": offset}
    box = [x_min, y_min, z_min, x_max, y_max, z_max]
    if all(v is not None for v in box):
        params.update({
            "x_min": x_min, "y_min": y_min, "z_min": z_min,
            "x_max": x_max, "y_max": y_max, "z_max": z_max,
        })
    if name_contains:
        params["name_contains"] = name_contains
    if waypoints_only:
        params["waypoints_only"] = True
    return await game.command("get_items", params)


# ---------------------------------------------------------------------------
# Tool: place_item
# ---------------------------------------------------------------------------

@mcp.tool()
async def place_item(
    item_name: str,
    x: float | None = None,
    y: float | None = None,
    z: float | None = None,
    grid_x: int | None = None,
    grid_y: int | None = None,
    grid_z: int | None = None,
    yaw: float = 0.0,
    pitch: float = 0.0,
    roll: float = 0.0,
    waypoint_order: int | None = None,
) -> dict[str, Any]:
    """Place an ITEM (anchored object) in the map — item checkpoint/finish
    gates, boost/effect items, scenery props. Items are free-placed, not
    grid-snapped.

    Position can be given either way:
      - x/y/z: float GAME units (the frame get_items reports). Conversion from
        grid coords: x_game = grid_x*32, y_game = (grid_y − 8)*8, z_game =
        grid_z*32 — note the −8 on Y (grid Y 9 ⇒ game Y 8).
      - grid_x/grid_y/grid_z: integer grid cell; the item is placed at the
        centre of that cell, on the cell's floor level.

    Rotations are radians. yaw spins around the vertical axis (0 faces −Z /
    North, matching direction=0); pitch/roll tilt the item — e.g. pitch ±π/2
    turns a gate horizontal for airborne crossings, and roll ≈ ±0.4636 lays a
    gate flush on a Slope2 face.

    Waypoint gate items automatically get the correct waypoint property
    (Spawn/Goal/Checkpoint/StartFinish) from their model. After placing,
    verify with get_items or find_waypoints, and save_map to persist.

    Args:
        item_name:      Exact catalog item name, case-sensitive. Use
                        get_available_items(name_contains=...) to discover
                        names (e.g. "GateCheckpoint16m", "GateSpecialBoost").
        x, y, z:        Position in float game units (alternative 1).
        grid_x/y/z:     Grid cell to centre the item in (alternative 2).
        yaw:            Rotation around vertical axis, radians (default 0).
        pitch, roll:    Tilt, radians (default 0).
        waypoint_order: Optional Order value for waypoint items (default 0;
                        only meaningful for linked checkpoints).

    Returns:
        The placed item as get_items would report it, plus the map's new
        item_count.
    """
    game = await _require_game()
    params: dict[str, Any] = {
        "item_name": item_name,
        "yaw": yaw, "pitch": pitch, "roll": roll,
    }
    if all(v is not None for v in (x, y, z)):
        params.update({"x": x, "y": y, "z": z})
    elif all(v is not None for v in (grid_x, grid_y, grid_z)):
        params.update({"grid_x": grid_x, "grid_y": grid_y, "grid_z": grid_z})
    else:
        raise ValueError(
            "place_item needs either x/y/z (game units) or grid_x/grid_y/grid_z"
        )
    if waypoint_order is not None:
        params["waypoint_order"] = waypoint_order
    return await game.command("place_item", params)


# ---------------------------------------------------------------------------
# Tool: get_available_items
# ---------------------------------------------------------------------------

@mcp.tool()
async def get_available_items(
    name_contains: str | None = None,
    limit: int = 500,
    offset: int = 0,
) -> dict[str, Any]:
    """List item names from the game's global catalog, for use with place_item.

    The catalog contains several chapters (blocks, items, macroblocks…); each
    entry carries its chapter index so item articles can be told apart from
    same-named block articles. Names are case-sensitive.

    ALWAYS filter with name_contains — the unfiltered catalog has thousands of
    entries. Useful filters: "GateCheckpoint", "GateFinish", "GateSpecial"
    (boost/effect gates), "Turbo", "Tree", "RoadSign".

    Args:
        name_contains: Case-insensitive substring filter (strongly advised).
        limit:         Max entries per call (default 500).
        offset:        Skip the first N matches (pagination).

    Returns:
        A dict with:
          - items: array of {name, chapter}
          - returned, total_matching, has_more: pagination info
          - chapter_count: number of catalog chapters
    """
    game = await _require_game()
    params: dict[str, Any] = {"limit": limit, "offset": offset}
    if name_contains:
        params["name_contains"] = name_contains
    return await game.command("get_available_items", params)


# ---------------------------------------------------------------------------
# Tool: save_map
# ---------------------------------------------------------------------------

@mcp.tool()
async def save_map() -> dict[str, Any]:
    """Trigger an in-game map save.

    Call this periodically while building, and always before closing the
    editor, to avoid losing work.

    Returns:
        A dict confirming the save was triggered.
    """
    game = await _require_game()
    return await game.command("save_map")


# ---------------------------------------------------------------------------
# Tool: list_maps
# ---------------------------------------------------------------------------

@mcp.tool()
async def list_maps() -> dict[str, Any]:
    """List all map files (*.Map.Gbx) in the user's Trackmania Maps folder.

    Works from any game state — the editor does not need to be open.

    Returns:
        A dict with:
          - maps: array of {path, name} objects. `path` is relative to the
            Maps folder and is the exact value switch_map() expects.
          - count: total number of maps found.
    """
    game = await _require_game()
    return await game.command("list_maps")


# ---------------------------------------------------------------------------
# Tool: get_editor_status
# ---------------------------------------------------------------------------

@mcp.tool()
async def get_editor_status() -> dict[str, Any]:
    """Report whether the map editor is open and the progress of any map switch.

    Works from any game state. Use this to poll after switch_map(), or to
    check which map is currently loaded.

    Returns:
        A dict with:
          - in_editor: True if the map editor is open
          - switch_status: "idle" | "switching" | "error"
          - switch_error: error message when switch_status is "error"
          - switch_target: map path of the last requested switch
          - inventory_loaded: True once the block inventory is fully loaded
          - map_name, map_file: present when a map is open in the editor
    """
    game = await _require_game()
    return await game.command("get_editor_status")


# ---------------------------------------------------------------------------
# Tool: switch_map
# ---------------------------------------------------------------------------

SWITCH_TIMEOUT = 120.0  # seconds to wait for the new map to finish loading
SWITCH_POLL_INTERVAL = 1.0


@mcp.tool()
async def switch_map(map_path: str, save_first: bool = False) -> dict[str, Any]:
    """Close the current editor session and open another map in the editor.

    WARNING: unsaved changes to the current map are DISCARDED unless
    save_first=True. The game passes through the main menu during the switch,
    which takes several seconds; this tool waits until the new map is loaded.

    Args:
        map_path:   Map file path relative to the Maps folder, exactly as
                    returned by list_maps(), e.g. "My Maps/MyTrack.Map.Gbx".
        save_first: Save the currently open map before leaving the editor.
                    Only reliable for maps that have been saved before
                    (a brand-new unsaved map opens a filename dialog).

    Returns:
        The final editor status dict (see get_editor_status) once the new
        map is loaded. Raises an error if the switch fails or times out.
    """
    game = await _require_game()
    await game.command("switch_map", {"map": map_path, "save_first": save_first})
    log.info("Switching map to '%s' …", map_path)

    deadline = asyncio.get_running_loop().time() + SWITCH_TIMEOUT
    last_error: str | None = None
    while asyncio.get_running_loop().time() < deadline:
        await asyncio.sleep(SWITCH_POLL_INTERVAL)
        try:
            status = await game.command("get_editor_status")
        except RuntimeError as exc:
            # Loading screens can starve the plugin's frame loop; keep polling.
            last_error = str(exc)
            continue

        if status.get("switch_status") == "error":
            raise RuntimeError(f"Map switch failed: {status.get('switch_error')}")
        if status.get("switch_status") == "idle" and status.get("in_editor"):
            log.info("Map switch complete: %s", map_path)
            return status

    raise RuntimeError(
        f"Timed out waiting for map '{map_path}' to load (>{SWITCH_TIMEOUT}s)."
        + (f" Last poll error: {last_error}" if last_error else "")
    )


# ---------------------------------------------------------------------------
# Tool: get_block_info
# ---------------------------------------------------------------------------

# Face index constants for rotation helpers
_FACES = ["north", "east", "south", "west"]
_FACE_OFFSETS = {"north": (0, -1), "east": (1, 0), "south": (0, 1), "west": (-1, 0)}
# Spawn yaw → approximate compass direction (radians, 0=North, π/2=West, π=South, 3π/2=East)
_YAW_DIRS = [
    (0.0,   "North (−Z, dir=0)"),
    (1.571, "West  (−X, dir=3)"),
    (3.141, "South (+Z, dir=2)"),
    (4.712, "East  (+X, dir=1)"),
]


def _yaw_to_compass(yaw: float) -> str:
    import math
    yaw = yaw % (2 * math.pi)
    best, label = min(_YAW_DIRS, key=lambda t: abs(t[0] - yaw))
    return label


def _rotate_face(face_idx: int, direction: int) -> int:
    """Rotate a block-local face index into the world frame.

    Empirically verified across 30 official campaign maps: a block placed
    with direction D exposes its local (dir=0) faces rotated by (D+2)%4,
    not by D. (Same convention as gates: direction is opposite to travel.)
    """
    return (face_idx + direction + 2) % 4


def _interpret_block_info(data: dict[str, Any], direction: int | None = None) -> str:
    """
    Build a human-readable connection summary for a block.
    If direction is given, show rotated (world-frame) connections.
    """
    sz = data.get("size", {})
    clips = {
        "north": data.get("clips_north", 0),
        "east":  data.get("clips_east",  0),
        "south": data.get("clips_south", 0),
        "west":  data.get("clips_west",  0),
    }
    open_local = [f for f in _FACES if clips[f] > 0]

    lines = [
        f"Block: {data['name']}",
        f"  Waypoint type : {data.get('waypoint_type', 'None')}",
        f"  Is road       : {data.get('is_road', False)}",
        f"  Grid size     : {sz.get('x',1)}×{sz.get('y',1)}×{sz.get('z',1)} (x×y×z cells)",
        f"  Open faces (dir=0 frame): {', '.join(open_local) if open_local else 'none'}",
    ]

    spawn = data.get("spawn", {})
    if spawn:
        yaw_desc = _yaw_to_compass(spawn.get("yaw", 0.0))
        lines.append(f"  Car entry yaw  : {spawn.get('yaw', 0):.3f} rad ≈ {yaw_desc}")

    if direction is not None:
        world_open = []
        for i, face in enumerate(_FACES):
            if clips[face] > 0:
                world_face = _FACES[_rotate_face(i, direction)]
                dx, dz = _FACE_OFFSETS[world_face]
                world_open.append(
                    f"{world_face} (exit offset: Δx={dx:+d}, Δz={dz:+d})"
                )
        lines.append(
            f"  Open faces at dir={direction}: {', '.join(world_open) if world_open else 'none'}"
        )

    return "\n".join(lines)


@mcp.tool()
async def get_block_info(block_name: str, direction: int | None = None) -> dict[str, Any]:
    """Query live geometry and connection data for a named block.

    Returns the block's grid footprint, open connection faces (clips), and car
    spawn position/heading — all sourced directly from the game engine.

    **Call this before placing any curve, slope, transition, or tilt block.**

    Args:
        block_name: Internal block ID, e.g. "RoadTechCurve1".
        direction:  Optional placement direction (0–3). When supplied, the response
                    includes rotated (world-frame) connection faces and exit offsets.

    Returns:
        A dict containing:
          - name, is_road, waypoint_type
          - size {x, y, z}: grid cells occupied (footprint)
          - bb_min, bb_max: bounding box offsets in block-local grid coords
          - clips_north/east/south/west: total road connection count per face (dir=0 frame)
          - spawn {x, y, z, yaw, pitch, roll}: car entry in block-local game units (dir=0 frame)
          - unit_count, units[]: per-cell clip counts and cell offsets
          - summary: human-readable connection description
    """
    game = await _require_game()
    data = await game.command("get_block_info", {"block_name": block_name})
    data["summary"] = _interpret_block_info(data, direction)
    return data


# ---------------------------------------------------------------------------
# Tool: actualize_knowledge
# ---------------------------------------------------------------------------

# Matches any word that looks like a TM block name (CamelCase, starts uppercase)
_BLOCK_RE = re.compile(r'\b([A-Z][A-Za-z0-9]{4,})\b')


def _blocks_mentioned_in_kb() -> set[str]:
    """Scan all .md files in KNOWLEDGE_DIR and extract potential block name tokens."""
    found: set[str] = set()
    if not KNOWLEDGE_DIR.exists():
        return found
    for md_file in KNOWLEDGE_DIR.glob("*.md"):
        text = md_file.read_text(encoding="utf-8")
        for match in _BLOCK_RE.finditer(text):
            found.add(match.group(1))
    return found


@mcp.tool()
async def actualize_knowledge() -> dict[str, Any]:
    """Compare the live block list from the game against the knowledge base files.

    Scans all .md files in the knowledge/ folder for block name tokens, then
    checks them against the actual block inventory reported by the game.

    Coverage uses **prefix matching**: if the KB mentions `RoadTechSpecialBoost`,
    all variants like `RoadTechSpecialBoostSlope`, `RoadTechSpecialBoostTiltLeft`
    are considered covered. This reflects the KB's pattern-based documentation style.

    Returns:
        A dict with:
          - kb_files: list of .md files in the knowledge base
          - game_block_count: total blocks in the current game version
          - kb_mentioned_count: unique block-name tokens found in the KB
          - coverage_pct: % of game blocks covered by a KB prefix token
          - uncovered_blocks: game blocks with NO KB token as a prefix
            (these represent genuinely undocumented block patterns)
          - stale_kb_tokens: KB tokens that don't match or prefix-match any game block
            (may indicate outdated names)
    """
    game = await _require_game()
    result = await game.command("get_available_blocks")
    game_blocks: list[str] = sorted(result.get("blocks", []))
    game_set: set[str] = set(game_blocks)

    kb_tokens = _blocks_mentioned_in_kb()
    known_families = {
        "RoadTech", "RoadDirt", "RoadBump", "RoadIce", "RoadWater",
        "PlatformTech", "PlatformGrass", "PlatformDirt", "PlatformIce",
        "PlatformWater", "Platform", "DecoHill", "DecoCliff", "DecoWall",
        "DecoPlatform", "OpenGrass", "OpenDirt", "OpenTech", "OpenIce",
        "Gate", "Canopy", "Rally", "Snow", "Stage",
        "TrackWall", "Water", "Structure", "Technics", "Stand",
    }
    kb_block_tokens: list[str] = sorted(
        t for t in kb_tokens if any(t.startswith(f) for f in known_families)
    )
    kb_files = sorted(p.name for p in KNOWLEDGE_DIR.glob("*.md")) if KNOWLEDGE_DIR.exists() else []

    # Prefix-match coverage: a game block is "covered" if any KB token is a prefix of it
    def is_covered(block: str) -> bool:
        return any(block.startswith(tok) for tok in kb_block_tokens)

    uncovered = [b for b in game_blocks if not is_covered(b)]
    covered_count = len(game_blocks) - len(uncovered)
    coverage_pct = round(covered_count / len(game_blocks) * 100, 1) if game_blocks else 0.0

    # Stale: KB tokens that neither exactly match nor prefix-match any game block
    stale = sorted(
        tok for tok in kb_block_tokens
        if not any(b.startswith(tok) for b in game_set) and tok not in game_set
    )

    return {
        "kb_files": kb_files,
        "game_block_count": len(game_blocks),
        "kb_mentioned_count": len(kb_block_tokens),
        "coverage_pct": coverage_pct,
        "uncovered_count": len(uncovered),
        "stale_kb_tokens_count": len(stale),
        "uncovered_blocks": uncovered,
        "stale_kb_tokens": stale,
    }


# ---------------------------------------------------------------------------
# Entry point
# ---------------------------------------------------------------------------

def main() -> None:
    mcp.run(transport="stdio")


if __name__ == "__main__":
    main()
