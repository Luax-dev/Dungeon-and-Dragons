extends Node2D


@export var MAX_HEALTH := 100
var health : float


func  _ready() -> void:
	health = MAX_HEALTH
	
