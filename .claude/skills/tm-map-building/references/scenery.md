# Scenery & Decoration Recipes

Official maps carry 1×–10× more scenery than route. Blocks build LANDFORMS,
items add PROPS. (Items are read-only for now — when building, use block
scenery and note item ideas for the user.)

## Landforms (blocks)

- **Terraces / mesas / canyons**: stacked `DecoWallBasePillar` columns with
  `DecoWallBaseGrass`/`DecoWallBase` tops. Vary heights by 1–3 Y per terrace.
  Canyon = two pillar walls flanking the route.
- **Hills**: `DecoHill*Slope2*` skirts around plateaus; `DecoHillDirt*` for
  dirt themes. `OpenGrassHillsShort*` = 1-cell moguls.
- **Cliffs**: `DecoCliff8/10*` (Straight, CornerIn/Out, Diag, Top variants)
  ring elevated ground and water; `DecoCliffDirtTop*` = dirt canyon rims.
- **Water**: `PlatformWaterBase`/`WaterBase` ponds with `DecoCliff`/shore
  rings; moat rings under sweepers.
- **Waterfall**: elevated `WaterDirtStraight` (or `RoadWater*` creek) ending
  in `WaterDirtStraightToWaterWall` + stacked `WaterWallPillar`, spilling
  into a ground pond. RoadWater chains can cross ABOVE the track as pure
  scenery creeks.
- **Supports**: every elevated route cell stands on matching `TrackWall*Pillar`
  (profile-matched: Straight/Curve2/Chicane/DiagRight variants) or
  `StructurePillar`/`DecoWallBasePillar` stacks. Nothing floats unsupported
  except intentional mid-air stunt gates.
- **Architecture**: `RallyCastleWall*` towers as finish plinths and bridges;
  `Canopy*` roofs (End caps drivable); `Stand*` grandstands near start/finish;
  `TechnicsScreen*` screens; `StageTechnicsLight*` rigs; underpass arches
  `TrackWallArch1x1SideTop`.

## Props (items — read these on reference maps for inspiration)

- Seasonal ground cover: `Fall`/`Winter`/`Spring`/`Summer` tuft clusters +
  trees (`SummerPalmTree`, `FirSnowTall`…), hundreds per map, on and around
  the landforms.
- Track furniture: `RoadSignC` chevrons fanned in yaw-stepped arcs (0.25–0.4
  rad steps) around banked corners, or laid flat (pitch π/2) as painted
  arrows on slope faces; `Sparkler8m` yaw-stepped arcs / `Sparkler16m` butted
  rails as glowing fences; barrier items (`RallyBarrier`, `SnowBarrier`)
  pitched/rolled in small increments (~0.16 rad) to hug grades and pipe lips;
  `Flag8m/16m` lines marking edges; `ShowFogger8m` fog columns marking hazard
  windows; `LightCube*`, balloons, inflatables for festive themes.
- Composition rules seen: props follow the racing line (players see corners,
  crests, gate frames); prop clusters sit ON scenery terraces, not random
  cells; light fences trace the intended line at night.
