# Block Placement & Exit Coordinate Guide

This document explains how to correctly chain blocks using `get_block_info` output.
Mistakes here are the #1 source of misplaced blocks — read carefully before placing
any non-trivial block (curves, slopes, transitions, multi-cell blocks).

---

## Core Rule

> **Always call `get_block_info(block_name, direction)` with the EXACT direction you
> will use when placing.** The exit offsets are direction-dependent and change with
> each rotation.

---

## How Exit Offsets Work

`get_block_info` returns lines like:

```
Open faces at dir=2: south (exit offset: Δx=+0, Δz=+1), west (exit offset: Δx=-1, Δz=+0)
```

The **exit offset is added to the anchor** to get the grid cell that the adjacent
block must occupy (or connect from):

```
connecting_cell = anchor + exit_offset
```

Example: `RoadTechCurve4` at anchor **(25, 9, 22)**, dir=2:
- South exit: Δz=+1 → connecting cell = **(25, 9, 23)**
- West exit:  Δx=-1 → connecting cell = **(24, 9, 22)**

The **adjacent block's anchor** must be placed so that *its* connecting face lands
on that same cell. For a 1×1 straight the anchor IS the connecting cell. For larger
blocks, use `get_block_info` on the next block too and work backwards from its entry
offset.

---

## Multi-Cell Blocks (Curves, Slopes, etc.)

Multi-cell blocks have a 3-D footprint. The anchor (x, y, z) you pass to
`place_block` is always the **minimum-coordinate corner** of that footprint. The
exits are not necessarily at that corner — they are at specific cells on the
footprint edge, described by the offsets.

**Do not try to place another block inside an occupied footprint.** For example,
`RoadTechCurve4` at (25, 9, 22) dir=2 occupies cells x=25–28, z=22–25. Any attempt
to place at x=26 z=23 will fail with "position occupied".

---

## Worked Example: Booster → Wide Curve → Slope

### Blocks placed
| Block | Anchor | Dir | Notes |
|---|---|---|---|
| `RoadTechSpecialBoost` | (25, 9, 21) | 0 (N) | 1×1, exits north (z=20) and south (z=22) |
| `RoadTechCurve4` | (25, 9, 22) | 2 (S) | 4×4 footprint x=25–28, z=22–25 |
| `RoadTechSlopeStart2x1` | (29, 9, 25) | 3 (W) | 1×2×2 footprint |

### Why dir=2 (South) for the Curve?

At **dir=0 (North)** `RoadTechCurve4` has:
- North exit → Δz=-1 → cell (25, 9, 21) ✓ connects to booster
- East exit  → Δx=+1 → cell (26, 9, 22) — but this is **inside** the footprint, unusable

At **dir=2 (South)** `RoadTechCurve4` has:
- South exit → Δz=+1 → cell (25, 9, 23) — aligns with booster at z=21 *entering* from south ✓
- West exit  → Δx=-1 → cell (24, 9, 22) — second exit going west

Wait — the user confirmed the actual exits at dir=2 (from in-game) are:
- **(25, 9, 21)** — connects back toward the booster (entry from booster)
- **(29, 9, 25)** — the far exit of the turn

The `get_block_info` offsets alone were not sufficient to determine this; the
**in-game visual** was the authoritative source. When offset math is ambiguous,
verify by placing the block and checking connectivity in the editor visually.

### Slope Placement

`RoadTechSlopeStart2x1` at **(29, 9, 25) dir=3 (West)**:
- Connects its entry to the Curve4's exit at (29, 9, 25)
- Car launches uphill heading west

---

## Tracking Car Travel Direction Through the Chain

The **car's travel direction** is not the same as the **block's `dir` parameter**.
`dir` describes the block's rotation/orientation, not which way the car moves.

You must track the car's heading explicitly through each block:

1. **Straight blocks**: heading unchanged.
2. **90° curve**: heading rotates 90° (left or right depending on curve variant).
3. **Slope**: heading unchanged, but elevation changes.
4. **Transition blocks**: heading unchanged.

### Worked example: Booster → Curve4(dir=S) → SlopeStart(dir=W)

| Step | Block | Car heading BEFORE | Car heading AFTER |
|---|---|---|---|
| 1 | `RoadTechSpecialBoost` (25,9,21) dir=N | South (+Z) | South (+Z) |
| 2 | `RoadTechCurve4` (25,9,22) dir=S | South (+Z) | **East (+X)** ← 90° left turn |
| 3 | `RoadTechSlopeStart2x1` (29,9,25) dir=W | East (+X) | East (+X), climbing |
| Launch | off slope high end (x=30) | **East (+X)** | flies East → lands ~x=40 |

**Lesson**: even though the slope block has `dir=W`, the car was already traveling
East when it hit the slope (because the curve turned it). The slope's `dir` only
describes its footprint orientation — it does NOT reverse the car. The car launched
**East**, not West. The landing strip must therefore be placed at **higher X**, not
lower X.

### General rule
> After every curve or turn block, update your mental model of the car's heading.
> Derive the landing zone direction from the **car's heading at launch**, not from
> the launching block's `dir` value.

---

## Picking the Right Curve Direction: Query All 4 First

Never guess which `dir` value gives you the open faces you need on a curve.
Instead, call `get_block_info(block_name, d)` for **all four directions** (0–3)
upfront, tabulate the open faces, then pick the one that matches:

| dir | RoadTechCurve3 open faces |
|-----|--------------------------|
| 0   | north + east             |
| 1   | east + south             |
| 2   | south + west             |
| 3   | west + north             |

**Rule of thumb for right turns** (car heading changes 90° clockwise):
- Traveling **East**, turning **South** → need west+south open → **dir=2**
- Traveling **South**, turning **West** → need north+west open → **dir=3**
- Traveling **West**, turning **North** → need east+north open → **dir=0**
- Traveling **North**, turning **East** → need south+east open → **dir=1**

Do not rotate by guessing then iterating — read the face table and choose once.

---

## Removing Multi-Cell Blocks

`get_map_state` reports the **MCP anchor** of a placed block, but the game's
`RemoveBlock` call operates on the **internal game anchor**, which may be a
different cell within the footprint.

**If `remove_block(anchor)` returns "no block found":**
1. Check the block's footprint size from `get_block_info`.
2. Try every cell in the footprint (e.g. for a 3×3 try z+1, z+2, x+1, etc.).
3. The first cell that succeeds is the true game anchor — note it for future removals.

---

## Checklist Before Placing a Non-Trivial Block

1. **Call `get_block_info(block_name, intended_direction)`** — note exits in that
   direction specifically.
2. **For curves**, query all 4 directions and pick by open-face match (see above).
3. **Compute connecting cells** = anchor + exit offsets.
4. **Check the footprint** (size x×y×z) to confirm no overlap with existing blocks.
5. **For the *next* block**, call `get_block_info` on it too and verify its entry
   cell matches the previous block's exit cell.
6. **After placing**, call `get_map_state()` to confirm the anchor landed where
   expected before continuing the chain.
7. **When in doubt**, trust the in-game editor visual over offset arithmetic —
   the hover inspector in the Action Log overlay shows the exact coordinates of
   any block under the cursor.
