# Trackmania Map Editor MCP

A bridge that lets AI agents (Claude, GPT-4, etc.) build Trackmania 2020 maps using natural-language instructions.

```
AI Agent (Claude)
      │  MCP tools
      ▼
Python MCP Server  ──TCP 9000──►  Openplanet Plugin (inside Trackmania)
  mcp_server/                          plugin/
```

---

## Architecture

| Layer | Language | Role |
|-------|----------|------|
| **Openplanet Plugin** | AngelScript | Runs inside TM2020; hosts a local TCP server on `127.0.0.1:9000`; executes editor commands |
| **Python MCP Server** | Python 3.11+ | Exposes MCP tools to the AI agent; connects to the plugin via TCP |
| **AI Agent** | — | Claude Desktop, Claude Code, or any MCP client |

---

## Prerequisites

- **Trackmania 2020** (Club Edition required for Openplanet plugins)
- **Openplanet** — <https://openplanet.dev/> — with **Developer Mode** enabled
- **Python 3.11+** and **uv** — <https://docs.astral.sh/uv/>
- **Git Bash** (for `deploy.sh` on Windows)

---

## Setup

### 1 — Deploy the Openplanet Plugin

```bash
# From the repo root (Git Bash / WSL):
./deploy.sh
```

This copies `plugin/` to `%USERPROFILE%\OpenplanetNext\Plugins\tm-map-editor-mcp\`.

Then in Trackmania:
1. Open the **Map Editor**
2. Press **F3** → Openplanet overlay
3. **Developer → Reload plugin** (or load `tm-map-editor-mcp` from the list)
4. Check the log for: `[MCP] Listening on 127.0.0.1:9000`

### 2 — Install the Python MCP Server

```bash
cd mcp_server
uv sync
```

### 3 — Connect to Claude Desktop

Add to your `claude_desktop_config.json`
(`%APPDATA%\Claude\claude_desktop_config.json` on Windows):

```json
{
  "mcpServers": {
    "trackmania": {
      "command": "uv",
      "args": [
        "--directory",
        "C:\\path\\to\\tm-map-editor-mcp\\mcp_server",
        "run",
        "server.py"
      ]
    }
  }
}
```

Restart Claude Desktop. You should see a 🔌 connector named **trackmania** appear.

### 4 — Test

With Trackmania open in the Map Editor and the plugin loaded, try asking Claude:

> "Place a start block at position 5, 9, 5, then add three straight tech roads heading north, and finish with a finish line block."

---

## MCP Tools

| Tool | Description |
|------|-------------|
| `place_block(block_name, x, y, z, direction)` | Place a named block at grid coordinates |
| `remove_block(x, y, z)` | Remove the block(s) at the given coordinates |
| `get_available_blocks()` | List valid block names |
| `get_map_state()` | Return all placed blocks and map dimensions |
| `save_map()` | Trigger an in-game map save |

---

## Coordinate System

```
X axis  ──►  East   (32 game units per grid step)
Y axis  ──►  Up     ( 8 game units per grid step)
Z axis  ──►  South  (32 game units per grid step)

Y = 9  →  default ground level in a 40-high map
```

**Directions:**

| Value | Name | Meaning |
|-------|------|---------|
| 0 | North | Block faces –Z |
| 1 | East  | Block faces +X |
| 2 | South | Block faces +Z |
| 3 | West  | Block faces –X |

---

## Development

### Reload the plugin after code changes

```bash
./deploy.sh
# Then in Openplanet overlay: Developer -> Reload plugin
```

### Run the MCP server in dev mode (with Inspector UI)

```bash
cd mcp_server
uv run mcp dev server.py
```

Open `http://localhost:5173` to test tools interactively.

---

## Known Limitations / Roadmap

- Only **block placement** is supported; items (custom objects) are not yet implemented
- Block inventory is a **static curated list**; dynamic enumeration via Fids is planned
- One TCP client at a time (single-agent workflow)
- The plugin requires **Developer Mode** in Openplanet (unsigned plugin)

---

## Reference

- [Openplanet docs](https://openplanet.dev/docs)
- [Editor++ plugin](https://github.com/XertroV/tm-editor-plus-plus) — primary AngelScript reference
- [MCP Python SDK](https://github.com/modelcontextprotocol/python-sdk)
- [Trackmania API reference](https://next.openplanet.dev/)
