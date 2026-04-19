# Current Goal

## Active milestone: Three-Zone Journey — vertical slice

The core systems are proven. The world has been reset. Goal now: build a complete, playable narrative journey across three zones in a single world scene.

The full game loop: spawn at Home → compass guides north → waterfront clue → compass guides SE → Sage's Grove → unlock lever → pull lever → cat sage spawns → branching dialogue → ending based on choice.

## Phase A — World layout + state foundation
- [x] Expand `world_state.gd` with lever, sage, and objective variables and signals
- [x] Rebuild `world.tscn` layout: three zones — Home (0,600), Waterfront (0,-800), Sage's Grove (900,0)
- [x] Zone content built programmatically via `world.gd._build_zones()` — `world.tscn` is a skeleton
- [x] `Building.tscn` created as reusable scene with `@export region_rect` and `collision_size`
- [ ] Asset/decorative pass: verify building crops, add props to each zone for visual identity

## Phase B — Compass system
- [ ] Create `scenes/ui/Compass.tscn` with ring and needle sprites
- [ ] Write `scripts/ui/compass.gd`: needle rotates toward `WorldState.objective_target`
- [ ] Integrate compass into HUD CanvasLayer, visible from spawn
- [ ] Set initial objective to Waterfront position on game start

## Phase C — North trigger (Home → Waterfront)
- [ ] Create `scenes/triggers/ZoneTrigger.tscn` as wide Area2D with exported event name
- [ ] Write `scripts/triggers/zone_trigger.gd`
- [ ] Place north ZoneTrigger in world (~500px wide strip)
- [ ] On trigger: instant teleport + white flash + clue dialogue + compass repoints SE

## Phase D — SE approach (Waterfront → Sage's Grove)
- [ ] Place SE ZoneTrigger near Sage's Grove
- [ ] On approach (~250px): compass goes wild + text pop "Something stirs nearby…"
- [ ] On trigger entry: compass dims, player is now in the Grove

## Phase E — Lever + hidden floor section
- [ ] Create `scenes/props/Lever.tscn` + `scripts/props/lever.gd`
- [ ] Lever starts locked; E prompt shows but fails with "It won't budge."
- [ ] Create `scenes/props/HiddenSection.tscn` + `scripts/props/hidden_section.gd`
- [ ] Walking HiddenSection sets `WorldState.lever_activated = true` + lever visual update
- [ ] Pulling activated lever sets `WorldState.lever_pulled = true` + spawns CatSage

## Phase F — Cat sage + branching dialogue + endings
- [ ] Create `scenes/npc/CatSage.tscn` + `scripts/npc/cat_sage.gd` (8-frame walk strip)
- [ ] Upgrade `dialogue_box.gd` to support choice nodes
- [ ] Write branching dialogue tree (3 beat points, 3 endings)
- [ ] Update `end_screen.gd` to read `WorldState.sage_choice` and show correct ending text
- [ ] Smoke test full flow: TitleScreen → all three zones → lever → cat dialogue → EndScreen

## Out of scope right now
- Save system
- Combat or inventory
- Day/night cycle
- Procedural content
- Audio (no audio assets available)
- Multiple NPCs or complex NPC schedules
