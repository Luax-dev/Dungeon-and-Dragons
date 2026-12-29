extends Area2D

var InteractablesInRange = []
@onready var label: Label = $Label
var canInteract = true

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Interact"):
		if InteractablesInRange.is_empty() == false && canInteract:
			canInteract = false
			label.hide()
			await InteractablesInRange.back().interact()
			canInteract = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if InteractablesInRange.is_empty() == false && canInteract:
		label.show()
	else:
		label.hide()

func _on_area_entered(area: Area2D) -> void:
	
	if area.InteractAble:
		InteractablesInRange.push_back(area)
		


func _on_area_exited(area: Area2D) -> void:
	InteractablesInRange.erase(area)
