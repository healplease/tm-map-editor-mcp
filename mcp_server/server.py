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
    game = _require_game()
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
