extends CharacterBody2D

@export var speed = 300.0
@export_range(0, 1) var acceleration = 0.1
@export_range(0, 1) var deceleration = 0.1
var is_started = false
var is_chested = false
@onready var crank: Sprite2D = $"../Camera2D2/Crank"

func _ready():
	$AnimatedSprite2D.play("default")
	$AnimationPlayer.play("RESET")
	$"../Boat/AnimatedSprite2D".play("default")
	return

func chest_time():
	is_chested = true
	$AnimatedSprite2D.play("chest")
	$AnimationPlayer.play("chest")

func _physics_process(delta: float) -> void:
	
	if Input.is_action_just_pressed("start"):
		is_started = true
		
	if position.y > $"../Walls".position.y + 300:
		position.y = position.y - 20
	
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
			crank.rotation += velocity.y * delta * acceleration / 1.4
		else: if ydirection < 0:
			velocity.y = move_toward(velocity.y, ydirection * speed, speed * acceleration)
			crank.rotation += velocity.y * delta * acceleration
		else:
			velocity.y = move_toward(velocity.y, 0, speed * deceleration)
			crank.rotation += delta * acceleration * 50
		move_and_slide()
