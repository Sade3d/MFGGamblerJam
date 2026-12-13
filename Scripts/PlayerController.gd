extends CharacterBody2D
@onready var color_rect: ColorRect = $"../ColorRect"
@onready var effect: Sprite2D = $"../HitEffect"
@onready var timer: Timer = $Timer
var dead = false

@export var speed = 250
@export_range(0, 1) var acceleration = 0.1
@export_range(0, 1) var deceleration = 0.1
var is_started = false
var is_chested = false

func _ready():
	$AnimatedSprite2D.play("default")
	$AnimationPlayer.play("RESET")
	$"../Boat/AnimatedSprite2D".play("default")
	if $MusicPlayer.playing:
		$MusicPlayer.stop()
	return
	
func change_Speed(revolution):
	speed = 250 * revolution + 50

func chest_time():
	is_chested = true
	$AnimatedSprite2D.play("chest")
	$AnimationPlayer.play("chest")

func _physics_process(delta: float) -> void:
	
	if Input.is_action_just_pressed("start"):
		is_started = true
		
	if position.y > $"../Walls".position.y + 300 and is_chested and not dead:
		Engine.time_scale = 0.5
		effect.visible = true
		color_rect.visible = true
		dead = true
		timer.start()
		return
		
	speed = move_toward(speed, 250, 0.3 * speed * deceleration)
	if speed > 750:
		speed = 750
	
	if is_started == true:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
		var xdirection := Input.get_axis("left", "right")
		var ydirection := Input.get_axis("up", "down")
		if xdirection:
			velocity.x = move_toward(velocity.x, xdirection * speed, speed * acceleration)
		else:
			velocity.x = move_toward(velocity.x, 0, speed * deceleration)
		if ydirection > 0:
			velocity.y = move_toward(velocity.y, ydirection * 1.4 * speed, 1.4 * speed * acceleration)
		else: if ydirection < 0:
			if is_chested:
				velocity.y = move_toward(velocity.y, 0.5 * ydirection * speed,  0.5 * speed * acceleration)
			else:
				velocity.y = move_toward(velocity.y, ydirection * speed, speed * acceleration)
		else:
			velocity.y = move_toward(velocity.y, 0, speed * deceleration)
		move_and_slide()

	
func _on_timer_timeout() -> void:
	color_rect.visible = false
	effect.visible = false
	$"../HitEffect/Deathsound".play()
	Engine.time_scale = 1
	get_tree().reload_current_scene()
