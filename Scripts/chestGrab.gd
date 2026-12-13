extends Area2D

@onready var player: CharacterBody2D = $"../Player"
@onready var camera: Camera2D = $"../Camera2D2"
@onready var walls: StaticBody2D = $"../Walls"

func _on_body_entered(CharacterBody2D) -> void:
	player.chest_time()
	camera.rise()
	walls.rise()
	queue_free()
	
