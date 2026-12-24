class_name Enemy extends CharacterScript

func _physics_process(_delta: float) -> void:
	
	var player := get_tree().get_first_node_in_group("Player")
	
	if !player: return
	
	# Get the input direction and handle the movement/deceleration.
	cur_direction = player.global_position - global_position
	cur_direction = cur_direction.normalized()
	character_movement()
