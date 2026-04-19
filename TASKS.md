# Tasks

## v0 — Core systems (complete)
- [x] Player dog moves with arrow keys, 4-dir walk/idle animation
- [x] Movement bob juice detail
- [x] Dog collision shape, camera follow
- [x] World boundary walls
- [x] WorldState autoload: day counter, dialogue_open flag, signals
- [x] DialogueBox autoload: line cycling, E to advance, closes cleanly
- [x] HUD autoload: day label, reacts to day_changed signal
- [x] NpcAnimal scene: Area2D range, "Press E" prompt, opens dialogue
- [x] StoryTrigger scene: one-shot Area2D, advance_day + trigger_ending
- [x] TitleScreen: press Enter → world.tscn
- [x] EndScreen autoload: shows narrative text, blocks input

---

## Phase A — World layout + state foundation

- [x] Add to `world_state.gd`: `lever_activated`, `lever_pulled`, `sage_choice`, `objective_target`, `objective_active`, signals `objective_set` and `objective_nearby`
- [x] Rebuild `world.tscn`: three zones laid out — Home ~(1500, 1400), Waterfront ~(1500, 300), Sage's Grove ~(2400, 1200)
- [x] Tile ground with grass tiles (town/tile_0000)
- [x] Place water tiles at Waterfront zone (town/tile_0050, tile_0060, tile_0100)
- [x] Place 2–3 building/prop tiles at Home zone
- [x] Create `Building.tscn` + `scripts/props/building.gd` — reusable StaticBody2D, `@export region_rect` and `collision_size` applied in `_ready()`
- [x] Move zone definitions into `world.gd` as typed constants (`ZONE_HOME`, `ZONE_WATERFRONT`, `ZONE_GROVE`)
- [x] `world.gd._build_zones()` instantiates all zone content at runtime
- [x] Strip static zone nodes from `world.tscn` — file is now a skeleton (Ground, Dog, Boundaries, SpawnPoint only)

> Systems complete. Asset/decorative pass remaining — zone visuals, building region_rect verification, props, water. Plan before executing.

- [ ] Verify and correct building `region_rect` crops against `tilemap_packed.png`
- [ ] Add 1–2 tree/fence props to HomeZone
- [ ] Add reed/bush props to WaterfrontZone edges
- [ ] Add tree cluster to SageGrove for visual identity

## Phase B — Compass system

- [ ] Create `scenes/ui/Compass.tscn`: Sprite2D ring (`minimap_ring_brown.png`) + Sprite2D needle (`minimap_arrow_a.png`)
- [ ] Write `scripts/ui/compass.gd`: `_process` rotates needle using `(objective_target - player.global_position).angle()`
- [ ] Wild mode: within 250px of target → rapid spin + show exclamation icon + Label "Something stirs nearby…"
- [ ] Add Compass to `hud.gd` CanvasLayer, visible immediately at game start
- [ ] Set `WorldState.objective_target` to Waterfront position in `world.gd` `_ready()`

## Phase C — North trigger (Home → Waterfront)

- [ ] Create `scenes/triggers/ZoneTrigger.tscn`: wide Area2D, `@export var event_name: String`
- [ ] Write `scripts/triggers/zone_trigger.gd`: `body_entered` → emit `WorldState` signal by event name
- [ ] Place north ZoneTrigger at y~600, width ~500px
- [ ] On "north_trigger" event: teleport dog to Waterfront position + white ColorRect flash (2 frames) + open DialogueBox with clue + set `objective_target` to Sage's Grove

## Phase D — SE approach

- [ ] Place SE ZoneTrigger near Sage's Grove (~200px radius)
- [ ] On "grove_trigger" event: `WorldState.objective_active = false`, compass dims
- [ ] Verify wild spin fires at ~250px approach before trigger

## Phase E — Lever + hidden floor section

- [ ] Create `scenes/props/Lever.tscn`: StaticBody2D + Sprite2D + Area2D interact range
- [ ] Write `scripts/props/lever.gd`: E press when locked → label "It won't budge."; E press when activated → set `lever_pulled`, spawn CatSage, hide self
- [ ] Create `scenes/props/HiddenSection.tscn`: Area2D with subtle tile marker
- [ ] Write `scripts/props/hidden_section.gd`: `body_entered` → `WorldState.lever_activated = true`, disable self
- [ ] Place both in Sage's Grove in world.tscn

## Phase F — Cat sage + endings

- [ ] Create `scenes/npc/CatSage.tscn`: CharacterBody2D + AnimatedSprite2D (cat_walk.png, 8 frames, 8fps)
- [ ] Write `scripts/npc/cat_sage.gd`: on spawn, face player, open branching dialogue
- [ ] Upgrade `dialogue_box.gd`: add `open_branching(tree: Array)` method supporting choice arrays
- [ ] Write dialogue tree: Beat 1 (2 choices) → Beat 2 (3 choices) → Beat 3 final (3 choices, sets `sage_choice`)
- [ ] Update `end_screen.gd`: show one of 3 ending texts based on `WorldState.sage_choice`
- [ ] Full smoke test: TitleScreen → walk to each zone → lever → dialogue → EndScreen
