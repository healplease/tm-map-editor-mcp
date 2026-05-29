"""
server.py — Trackmania Map Editor MCP Server

Exposes five tools to AI agents:
  place_block, remove_block, get_available_blocks, get_map_state, save_map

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
import sys
import uuid
from contextlib import asynccontextmanager
from dataclasses import dataclass, field
from typing import Any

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

    async def command(self, action: str, params: dict[str, Any] | None = None) -> dict[str, Any]:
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

            try:
                raw = await asyncio.wait_for(self.reader.readline(), timeout=CMD_TIMEOUT)
            except asyncio.TimeoutError as exc:
                raise RuntimeError(
                    f"Timed out waiting for response to '{action}' "
                    f"(>{CMD_TIMEOUT}s). Is the game still running?"
                ) from exc

            if not raw:
                raise RuntimeError("Game connection closed unexpectedly.")

            response = json.loads(raw.decode().strip())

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


def _require_game() -> GameClient:
    if _game is None:
        raise RuntimeError(
            "Not connected to Trackmania. "
            "Make sure the game is open in the Map Editor with the "
            "'TM Map Editor MCP' Openplanet plugin loaded and running."
        )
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

## Coordinate System
- X / Z : horizontal plane. Each integer step = 32 game units.
  - X increases East (+X), Z increases South (+Z).
- Y     : vertical. Each integer step = 8 game units.
  - Y = 9 is the default ground level for a standard 48-block map.
  - Y < 9 is underground; Y > 9 is elevated.
- All coordinates are non-negative integers.

## Direction Enum
| Value | Name  | Block "front" faces |
|-------|-------|---------------------|
|   0   | North | −Z (the block runs along +Z) |
|   1   | East  | +X (the block runs along +X) |
|   2   | South | +Z (the block runs along −Z) |
|   3   | West  | −X (the block runs along −X) |

**Road blocks extend along their facing axis.**
A RoadTechStraight with direction=0 (North) runs along the Z axis.
Use direction=1 (East) to make it run along X.

Start and Finish gates face the direction the *car approaches from*:
- If the car drives in the +Z direction (South), both gates need direction=0 (North)
  so the car passes through them heading away from the gate's "front".

## Required Workflow
1. **get_available_blocks()** — always call first to confirm block names.
2. **get_map_state()** — check what is already on the map and the grid size.
3. Every valid map needs exactly one RoadTechStart and one RoadTechFinish.
4. Place 3–5 blocks, then call get_map_state() to verify before continuing.
5. Call save_map() periodically and always after finishing.

## Common Block Names
| Name | Description |
|------|-------------|
| RoadTechStart | Start gate (mandatory, one per map) |
| RoadTechFinish | Finish gate (mandatory, one per map) |
| RoadTechCheckpoint | Checkpoint gate |
| RoadTechMultilap | Multilap gate |
| RoadTechStraight | Straight, 1 block |
| RoadTechStraightX2 | Straight, 2 blocks |
| RoadTechStraightX4 | Straight, 4 blocks |
| RoadTechCurve1 | Tight 90° turn |
| RoadTechCurve2 | Medium 90° turn |
| RoadTechCurve3 | Wide 90° turn |
| RoadTechSlope2Start | Slope start (uphill) |
| RoadTechSlope2End | Slope end (top) |
| RoadTechSlope2Straight | Straight slope |
| RoadTechBankLeft | Banked left |
| RoadTechBankRight | Banked right |

## Common Mistakes
- **Wrong Y**: Ground is Y=9. Y=0 or Y=1 places blocks underground.
- **Wrong gate direction**: Start/Finish direction = the direction the car *comes from*
  (opposite of the direction of travel).
- **Block not found**: Names are case-sensitive. Always verify with get_available_blocks().
- **Overlapping blocks**: Call remove_block() first if replacing an existing block.
- **Connecting curves**: A curve must share an endpoint face with the road it connects to.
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
    game = _require_game()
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
    game = _require_game()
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
    game = _require_game()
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
    game = _require_game()
    return await game.command("get_map_state")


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
    game = _require_game()
    return await game.command("save_map")


# ---------------------------------------------------------------------------
# Entry point
# ---------------------------------------------------------------------------

def main() -> None:
    mcp.run(transport="stdio")


if __name__ == "__main__":
    main()
