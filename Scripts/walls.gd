extends StaticBody2D

var is_started = false
var start_time
var chest_time
var chest_yposition
var chest = false
var collision_gone = false
@onready var collision: CollisionShape2D = $CollisionShape2D4

func _ready() -> void:
	collision.queue_redraw()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("start") and is_started == false:
		start_time = Time.get_ticks_msec()
		is_started = true
	if is_started and Time.get_ticks_msec() < 42000+start_time:
		position.y = 200 + (Time.get_ticks_msec() - start_time) / 10
		chest_yposition = position.y
		chest_time = Time.get_ticks_msec()
	else:
		if collision_gone == false and chest:
			collision.queue_free()
			collision_gone = true
		if position.y > 200 and chest:
			position.y = chest_yposition - ((Time.get_ticks_msec()-chest_time) / 5)
func rise():
	chest = true
