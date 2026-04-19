# Reusable Scene Patterns in Godot 4.x

## Scene Instancing (Prefab Pattern)

In Godot, a `.tscn` file is the equivalent of a prefab. Instance it anywhere:
- Drag `.tscn` into another scene in the editor
- Or at runtime: `var instance = preload("res://scenes/npc/NPC.tscn").instantiate()`

Changes to the source scene propagate to all instances. Per-instance overrides are set via `@export` variables in the Inspector.

**Save any subtree as a scene**: right-click a node in the Scene panel → Save Branch as Scene.

---

## NPC.tscn — Base Structure

```
NPC (CharacterBody2D)        ← root, attach npc.gd
├── Sprite2D
├── AnimationPlayer
├── CollisionShape2D
└── InteractionArea (Area2D) ← triggers dialogue when player enters
    └── CollisionShape2D
```

**npc.gd template:**

```gdscript
class_name NPC extends CharacterBody2D

@export var npc_name: String = "NPC"
@export var speed: float = 80.0
@export var dialog_lines: Array[String] = ["Hello!"]

@onready var sprite: Sprite2D = $Sprite2D
@onready var interaction_area: Area2D = $InteractionArea

signal dialog_triggered(speaker: String, lines: Array[String])

func _ready() -> void:
    interaction_area.body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
    if body.is_in_group("player"):
        dialog_triggered.emit(npc_name, dialog_lines)
```

**Usage**: In the level scene, connect `dialog_triggered` to the DialogueBox.

---

## Building.tscn — Base Structure

```
Building (StaticBody2D)      ← root, attach building.gd
├── Sprite2D                 ← or SubViewport for tiled interior
├── CollisionShape2D         ← blocks player movement
└── EntranceArea (Area2D)    ← optional: detect player near door
    └── CollisionShape2D
```

**building.gd template:**

```gdscript
class_name Building extends StaticBody2D

@export var building_name: String = "Building"
@export var interior_scene: PackedScene = null

@onready var entrance_area: Area2D = $EntranceArea

signal entrance_triggered(scene: PackedScene)

func _ready() -> void:
    if entrance_area:
        entrance_area.body_entered.connect(_on_entrance_entered)

func _on_entrance_entered(body: Node2D) -> void:
    if body.is_in_group("player") and interior_scene:
        entrance_triggered.emit(interior_scene)
```

---

## @export Patterns

```gdscript
# Basic types — editable per instance in Inspector
@export var health: int = 100
@export var label: String = "NPC"
@export var speed: float = 80.0

# Node reference — assign in editor
@export var spawn_point: Node2D

# Typed array — assign elements in Inspector
@export var patrol_points: Array[Vector2] = []

# PackedScene — drag .tscn file into the slot
@export var drop_scene: PackedScene
```

**Warning — shared array reference**: If you assign a default array in `@export`, all instances share the same array object. Duplicate it in `_ready()` if you mutate it:

```gdscript
@export var dialog_lines: Array[String] = []

func _ready() -> void:
    dialog_lines = dialog_lines.duplicate()  # safe per-instance copy
```

---

## @onready Pattern

Cache node references at startup. Avoids repeated `get_node()` calls:

```gdscript
@onready var sprite: Sprite2D = $Sprite2D
@onready var anim: AnimationPlayer = $AnimationPlayer
@onready var area: Area2D = $InteractionArea
```

If a node path is wrong, Godot prints a clear error at startup — easier to debug than a null reference mid-game.

---

## Scene Inheritance for NPC Variants

To create a specialized NPC (e.g., ShopkeeperNPC) without duplicating the base:

1. Open `NPC.tscn` → Scene menu → Save Branch as Inherited Scene → `ShopkeeperNPC.tscn`
2. In `ShopkeeperNPC.tscn`: override `@export` values and attach an extended script if needed
3. The base node structure is inherited; only overrides are stored

Use sparingly — prefer `@export` overrides over inheritance chains when possible.
