# Interaction Systems in Godot 4.x

## StoryTrigger / Area2D Pattern

**StoryTrigger.tscn structure:**

```
StoryTrigger (Area2D)        ← root, attach story_trigger.gd
└── CollisionShape2D         ← define trigger zone shape
```

**story_trigger.gd template:**

```gdscript
class_name StoryTrigger extends Area2D

@export var trigger_id: String = "trigger_1"
@export var trigger_once: bool = true

var has_triggered: bool = false

signal player_entered(id: String)
signal player_exited(id: String)

func _ready() -> void:
    body_entered.connect(_on_body_entered)
    body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
    if not body.is_in_group("player"):
        return
    if trigger_once and has_triggered:
        return
    has_triggered = true
    player_entered.emit(trigger_id)

func _on_body_exited(body: Node2D) -> void:
    if body.is_in_group("player"):
        player_exited.emit(trigger_id)
```

**Connect in level or game manager:**

```gdscript
@onready var intro_trigger: StoryTrigger = $Interactables/IntroTrigger

func _ready() -> void:
    intro_trigger.player_entered.connect(_on_intro_trigger_entered)

func _on_intro_trigger_entered(id: String) -> void:
    DialogueBox.show_lines(["Welcome to the neighborhood!"])
```

---

## Dialogue Trigger Variant

When a trigger should show dialogue directly without a separate manager:

```gdscript
class_name DialogueTrigger extends Area2D

@export var speaker_name: String = "NPC"
@export var dialog_lines: Array[String] = ["..."]

signal dialog_requested(speaker: String, lines: Array[String])

func _ready() -> void:
    dialog_lines = dialog_lines.duplicate()
    body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
    if body.is_in_group("player"):
        dialog_requested.emit(speaker_name, dialog_lines)
```

---

## Area2D Collision Layer / Mask Setup

Area2D has its own `collision_layer` and `collision_mask`, separate from its parent node.

| Node | collision_layer | collision_mask |
|---|---|---|
| Player (CharacterBody2D) | 2 (player) | 1 (terrain) + 4 (interactable) |
| StoryTrigger (Area2D) | 4 (interactable) | 2 (player) |
| WallLayer (TileMapLayer) | 1 (terrain) | — |

Use `body_entered` to detect `CharacterBody2D` / `RigidBody2D`.
Use `area_entered` to detect other `Area2D` nodes.

**Debug tip**: Enable Visible Collision Shapes during playtest (Godot viewport → Debug → Visible Collision Shapes) to confirm zones are positioned correctly.

---

## WorldState Autoload

A single autoload that holds game flags, player stats, and signals for UI decoupling.

### Registration

Project Settings → Globals → Autoload → select `world_state.gd` → name it `WorldState`

### world_state.gd template

```gdscript
extends Node

# Persistent flags
var visited_areas: Dictionary = {}
var completed_quests: Array[String] = []

# Player data
var player_health: int = 100
var player_max_health: int = 100

signal player_health_changed(new_health: int)
signal quest_completed(quest_id: String)
signal area_visited(area_name: String)

func take_damage(amount: int) -> void:
    player_health = max(0, player_health - amount)
    player_health_changed.emit(player_health)

func complete_quest(quest_id: String) -> void:
    if quest_id not in completed_quests:
        completed_quests.append(quest_id)
        quest_completed.emit(quest_id)

func mark_area_visited(area_name: String) -> void:
    if area_name not in visited_areas:
        visited_areas[area_name] = true
        area_visited.emit(area_name)

func has_visited(area_name: String) -> bool:
    return visited_areas.get(area_name, false)
```

### Usage from any scene

```gdscript
func _ready() -> void:
    WorldState.player_health_changed.connect(_on_health_changed)

func _on_damage_taken() -> void:
    WorldState.take_damage(10)

func _on_health_changed(new_health: int) -> void:
    health_bar.value = new_health
```

**Rules:**
- Never `queue_free()` an autoload — the engine will crash
- Keep it focused: flags, stats, signals. Not a catch-all manager
- Use signals to decouple UI from state rather than polling in `_process()`
