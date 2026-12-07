extends Button

@onready var controller = get_tree().get_root().find_child("RocketController", true, false)
@onready var build_manager = get_tree().get_root().find_child("BuildManager", true, false)

func _pressed() -> void:
	if not controller.is_launched:
		controller.launch_rocket()
		
func _process(delta: float) -> void:
	if build_manager.engine_count == 0:
		hide()
	else:
		show()
