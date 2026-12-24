extends Camera2D

@onready var player := get_tree().get_first_node_in_group("Player")

var cur_camera_bounds: Area2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	global_position = player.global_position
	
	if !cur_camera_bounds: return
	
	
