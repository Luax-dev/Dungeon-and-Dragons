extends Area2D

var HitablesInRange = []
var canHitt = true
@onready var animated_sprite_2d: AnimatedSprite2D = $"../AnimatedSprite2D"


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("attack"):
		if HitablesInRange.is_empty() == false && canHitt:
			canHitt = false
			await animated_sprite_2d.animation_finished
			await HitablesInRange.back().damage()
		

func _on_area_entered(area: Area2D) -> void:
	HitablesInRange.push_back(area)


func _on_area_exited(area: Area2D) -> void:
	HitablesInRange.erase(area)
