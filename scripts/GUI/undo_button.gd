extends Button
@onready var build_manager = get_tree().get_root().find_child("BuildManager", true, false)

# Called when the node enters the scene tree for the first time.
func _pressed() -> void:
	build_manager.undo_last_part()
