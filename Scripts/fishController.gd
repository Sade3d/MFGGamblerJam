extends Area2D

@onready var timer: Timer = $Timer
@onready var color_rect: ColorRect = $"../ColorRect"
@onready var effect: Sprite2D = $"../HitEffect"
@onready var music: AudioStreamPlayer = $"../HitEffect/Deathsound"

# Called when the node enters the scene tree for the first time.
func _on_body_entered(_Player) -> void:
	Engine.time_scale = 0.5
	color_rect.visible = true
	effect.visible = true
	music.play()
	timer.start()
	
func _on_timer_timeout() -> void:
	color_rect.visible = false
	effect.visible = false
	Engine.time_scale = 1
	get_tree().reload_current_scene()
