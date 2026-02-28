extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var label = get_node("/root/node/UI/ObjectiveLabel")
	label.text = "Collect the gems"
