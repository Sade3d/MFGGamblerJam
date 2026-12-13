extends Button

@onready var player: CharacterBody2D = $"../../Player"

func _ready():
	visible = false

func _on_pressed() -> void:
	$Sprite2D.rotation_degrees += 30
	player.change_Speed($Sprite2D.rotation_degrees / 360)
	pass # Replace with function body.
