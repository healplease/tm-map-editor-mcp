# Reading Existing Maps (context-safe protocol)

Decorated maps hold 600–9200 blocks and up to 17,600 items. NEVER call
`get_map_state()` on an unknown map — census first, fetch narrow.

## Census trick

`get_blocks_in_area(0,0,0, 64,44,64, limit=1)` → `total_matching` is the FULL
count for one token's worth of output. Same with `name_contains` per family,
and `get_items(limit=1)`. Build a histogram from counts before fetching
anything.

## Protocol

1. `find_waypoints()` — the route skeleton. Discard nothing: entries at
   (-1,0,-1) are free-placed blocks (real, but off-grid).
2. Census: total blocks, then per family (`RoadTech`, `RoadDirt`, `RoadIce`,
   `RoadBump`, `Platform`, `Open`, `TrackWall`, `Deco`, `Water`, `Gate`,
   `Special`…), plus `get_items(limit=1)` and
   `get_items(waypoints_only=True)`.
3. Fetch FULLY only route-relevant families — road families are tiny even on
   huge maps (55 road blocks on a 9210-block map). Scenery stays as counts.
4. Items: fetch waypoint items and effect items (filters: Boost, Turbo,
   Reactor, NoEngine, SlowMotion, Reset) fully; sample ONE unfiltered page
   before histogramming scenery names.
5. Trace the route: chain road blocks through adjacent cells between
   waypoints; verify CP coverage (drivable scenery chains that skip CPs are
   decoys).

## Traps

- **Filter contamination**: `"Open"` matches `LoopEnd` ("l-opEnd");
  `"Platform"` matches `DecoPlatform*`. Subtract locally.
- **Free blocks**: grid-box queries exclude them. Census with x_min=-2 vs
  x_min=0 and diff the counts; a box containing (-1,0,-1) returns their names
  (but no usable coords). Free blocks are usually scenery/screens, but CAN be
  route elements (whole free-form maps exist; free effect-gate walls are
  common). Item waypoints are then the only route anchors.
- **DecoWallBasePillar floods**: 80–97% of blocks on terrain maps are support
  columns stacked at every Y. Never fetch Deco unfiltered.
- **Filtered item counts are lower bounds** (custom items have path-like
  names, e.g. `TM5TH_Assets_V1\Items\...` — season-prefix filters miss them).
- **Item Y**: `block_y = floor(y_game/8) + 8` — a "grid_y 4" palm tree is
  really standing at block level 12.
- Seasonal prop prefixes (`Fall`, `Winter`, `Spring`, `Summer`) follow the
  map's aesthetic, not the campaign or surface — sample, don't infer.
