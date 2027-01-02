extends CharacterBody2D

var speed = 100
var player_chase = false
var player = null

func _on_detection_area_body_entered(body: Node2D) -> void:
	print("its in")
	player = body


func _on_detection_area_body_exited(body: Node2D) -> void:
	print("out")
