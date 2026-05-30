# Gate Blocks (37) — Standalone Gameplay Objects

Gates are **freestanding** objects that provide gameplay functions (start, finish, checkpoint, special effects).
Unlike integrated `Road*Start` / `Road*Checkpoint` blocks, these Gates are placed independently
and can be positioned above any surface or in mid-air.

---

## Standard Gates

| Block name | Purpose |
|---|---|
| `GateCheckpoint` | Standalone checkpoint — place anywhere on the track |
| `GateFinish` | Standalone finish arch |

## Gameplay Environment Gates

These transport the car to a specific game mode / environment on entry.

| Block name | Description |
|---|---|
| `GateGameplayDesert` | Switches to Desert environment |
| `GateGameplaySnow` | Switches to Snow environment |
| `GateGameplayStadium` | Switches to Stadium environment |
| `GateGameplayRally` | Switches to Rally environment |

## Expandable Gates

Expandable gates grow/shrink based on road width beneath them.

| Block name | Description |
|---|---|
| `GateExpandableFinish` | Expandable finish arch |
| `GateExpandableGameplayDesert` | Expandable environment switch — Desert |
| `GateExpandableGameplaySnow` | Expandable environment switch — Snow |
| `GateExpandableGameplayStadium` | Expandable environment switch — Stadium |
| `GateExpandableGameplayRally` | Expandable environment switch — Rally |
| `GateExpandableSpecialBoost` | Expandable boost gate |
| `GateExpandableSpecialCruise` | Expandable cruise-control gate |
| `GateExpandableSpecialFragile` | Expandable fragile gate |
| `GateExpandableSpecialNoBrake` | Expandable no-brake gate |
| `GateExpandableSpecialNoEngine` | Expandable no-engine gate |
| `GateExpandableSpecialNoSteering` | Expandable no-steering gate |
| `GateExpandableSpecialReset` | Expandable reset gate |
| `GateExpandableSpecialSlowMotion` | Expandable slow-motion gate |
| `GateExpandableSpecialTurbo` | Expandable turbo gate |
| `GateExpandableSpecialTurboRoulette` | Expandable random-turbo gate |

## Special Effect Gates (fixed width)

| Block name | Effect applied when car passes through |
|---|---|
| `GateSpecialBoost` | Speed boost |
| `GateSpecialBoostOriented` | Directional boost (car boosted in gate's facing direction) |
| `GateSpecialCruise` | Cruise control begins |
| `GateSpecialFragile` | Next block the car touches is fragile |
| `GateSpecialNoBrake` | Brakes disabled |
| `GateSpecialNoEngine` | Engine cut |
| `GateSpecialNoSteering` | Steering locked |
| `GateSpecialReset` | Car will reset at next error |
| `GateSpecialSlowMotion` | Slow motion starts |
| `GateSpecialTurbo` | Turbo boost |
| `GateSpecialTurboRoulette` | Random-direction turbo |

---

## Notes for Agents

- Gates are placed with the same `(x, y, z, direction)` API as road blocks.
- `direction` on a gate = the direction the car travels **through** the gate (same as travel direction, opposite of Start/Finish gate convention).
- `GateCheckpoint` and `GateFinish` are useful when you want to span the full visual width independently of the road shape beneath.
- Expandable gates automatically match the width of the road — safer bet than fixed-width gates on wide tracks.
