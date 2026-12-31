extends Area2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


var isBrocken = false


func damage() -> void:
	if isBrocken == false:
		animated_sprite_2d.play("bracking")
		await animated_sprite_2d.animation_finished
		isBrocken = true
