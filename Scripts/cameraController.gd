extends Camera2D

var is_started = false
var start_time
var chest_time
var chest_yposition
var chest = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("start") and is_started == false:
		start_time = Time.get_ticks_msec()
		is_started = true
		$Button.visible = true
	if is_started and Time.get_ticks_msec() < 42000+start_time:
		position.y = 200 + (Time.get_ticks_msec() - start_time) / 10
		chest_yposition = position.y
		chest_time = Time.get_ticks_msec()
	else:
		if position.y > 200 and chest:
			position.y = chest_yposition - ((Time.get_ticks_msec()-chest_time) / 5)
		else: if is_started:
			$"../Boat/AnimatedSprite2D".play("win")
			$Button.visible = false
func rise():
	chest = true
