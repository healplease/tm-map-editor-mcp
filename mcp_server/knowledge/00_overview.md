# Trackmania 2020 Block Knowledge Base — Overview

This folder is the agent-facing knowledge base for block names and purposes.
Use `actualize_knowledge()` after a game update to detect added or removed blocks.

---

## How to Use This KB

1. **Start here** to pick the right surface family.
2. Open the relevant `<family>.md` file for specific block names.
3. Read `01_suffix_glossary.md` whenever a suffix is unfamiliar.
4. All block names are **case-sensitive** — copy them exactly.

---

## Surface Families at a Glance

| Family prefix | Surface look | Typical use |
|---|---|---|
| `RoadTech` | White/grey plastic stadium | Main speed sections, stadium layout |
| `RoadDirt` | Brown dirt/gravel | Off-road, rough terrain, mid-speed |
| `RoadBump` | Dark bumpy asphalt | Penalty roads, bumpy rally-style |
| `RoadIce` | White ice/snow | Slippery, low-grip sections |
| `RoadWater` | Water-themed tarmac | Aquatic aesthetic, normal grip |
| `PlatformTech` | Flat grey tech panels | Elevated platforms, jumps, tech islands |
| `PlatformGrass` | Flat green grass panels | Decorative elevated terrain, penalty zones |
| `PlatformDirt` | Flat brown dirt panels | Elevated dirt sections |
| `PlatformIce` | Flat white ice panels | Elevated ice sections |
| `PlatformWater` | Flat water panels | Water platform sections |
| `DecoHill` | Grass/dirt/ice hill mound | Scenery, out-of-bounds filler |
| `DecoCliff` | Rock cliff face | Map border walls, cliff scenery |
| `DecoWall` | Generic wall panel | Map walls, corridors, arches |
| `DecoPlatform` | Decorative flat platform | Floating visual elements, no gameplay |
| `OpenGrass` | Roadside grass terrain | Zone/shoulder areas beside roads |
| `OpenDirt` | Roadside dirt terrain | Zone/shoulder areas beside roads |
| `OpenTech` | Roadside tech terrain | Zone/shoulder areas beside roads |
| `OpenIce` | Roadside ice terrain | Zone/shoulder areas beside roads |
| `Gate` | Free-standing gate object | Floating checkpoints, finish arches |
| `Canopy` | Overhead canopy arch | Tunnel/canopy decoration |
| `RallyCastleRoad` | Stone castle road | Rally-style castle aesthetic |
| `RallyRoadDirtHigh/Low` | Rally dirt (high/low wall) | Rally stages, cross-country |
| `SnowRoad` | Snow/mountain road | Snow environment, steep slopes and tight banked hairpins |

---

## Key Rules

- Every map needs exactly **one** `RoadTechStart` and **one** `RoadTechFinish`.
- Ground level is **Y = 9**. Blocks at Y < 9 appear underground.
- If you need elevation for slopes/banks, start the track at Y = 11–13.
- Surface transitions (e.g. Tech→Dirt) require a dedicated `ToRoadDirt` block — you cannot connect them directly.
- Always call `get_available_blocks()` to confirm a name before using `place_block()`.

---

## KB Files

| File | Contents |
|---|---|
| `01_suffix_glossary.md` | What every name suffix means |
| `road_tech.md` | RoadTech blocks (259) |
| `road_dirt.md` | RoadDirt blocks (226) |
| `road_bump.md` | RoadBump blocks (220) |
| `road_ice.md` | RoadIce blocks (217) |
| `road_water.md` | RoadWater blocks (30) |
| `platforms.md` | All Platform* blocks (767) |
| `deco_scenery.md` | DecoHill, DecoCliff, DecoWall, DecoPlatform, Open*, Canopy |
| `gates.md` | Standalone Gate objects (37) |
| `transitions.md` | Cross-surface transition blocks |
| `road_snow.md` | SnowRoad blocks (49) — Snow environment |
| `rally.md` | Rally road variants (71) |
