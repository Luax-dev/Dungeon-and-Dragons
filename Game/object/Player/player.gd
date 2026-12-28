extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@export var speed : int = 300
var direction

func _process(delta: float) -> void:
	get_input()
	turn_player()
	move_and_slide()
	pass
	
func get_input() -> void:
	var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_direction * speed
	direction = input_direction
	
func turn_player() -> void:
	
	if Input.is_action_pressed("ui_left"):
		animated_sprite_2d.play("walk_lef")
	
	if Input.is_action_pressed("ui_right"):
		animated_sprite_2d.play("walk_right")

	if Input.is_action_pressed("ui_up"):
		animated_sprite_2d.play("walk_up")

	if Input.is_action_pressed("ui_down"):
		animated_sprite_2d.play("walk_down")
		
	if Input.is_action_just_released("ui_left",):
		animated_sprite_2d.play("Idle_left")
	
	if Input.is_action_just_released("ui_right",):
		animated_sprite_2d.play("Idle_right")
		
	if Input.is_action_just_released("ui_up",):
		animated_sprite_2d.play("Idle_up")
		
	if Input.is_action_just_released("ui_down"):
		animated_sprite_2d.play("Idle_down")
