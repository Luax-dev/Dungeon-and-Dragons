extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@export var speed : int = 600
@export var direction = "right"
@export var canMove = true
@export var isMoving = false

func _process(delta: float) -> void:
	#print(direction)
	get_input()
	if canMove: turn_player()
	move_and_slide()
	if Input.is_action_just_released("attack") :
		attac()
	pass
	
func get_input() -> void:
	if canMove:
		var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		print(str(input_direction))
		velocity = input_direction * speed
		
		if velocity.x < 0 || velocity.x > 0 || velocity.y < 0 || velocity.y > 0:
			isMoving = true
			
			if str(input_direction) == "(1.0, 0.0)":
				direction = "right"
			if str(input_direction) == "(-1.0, 0.0)":
				direction = "left"
			if str(input_direction) == "(0.0, -1.0)":
				direction = "up"
			if str(input_direction) == "(0.0, 1.0)":
				direction = "down"
		else:
			isMoving = false
	
func turn_player() -> void:
	if isMoving:
		animated_sprite_2d.play("walk_" + str(direction))
	elif isMoving == false:
		animated_sprite_2d.play("Idle_" + str(direction))
		
	
func attac() -> void:
	canMove = false
	if isMoving == false: animated_sprite_2d.play("stand_atack_" + str(direction))
	elif isMoving: animated_sprite_2d.play("move_atack_" + str(direction))
	
	else:
		print("Error player has no isMoving value")
	await animated_sprite_2d.animation_finished
	canMove = true
	turn_player()

	
