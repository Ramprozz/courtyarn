class_name Enemy extends CharacterScript

func _physics_process(_delta: float) -> void:
	
	var player := get_tree().get_first_node_in_group("Player")
	
	if !player: return
	
	# Get the input direction and handle the movement/deceleration.
	cur_direction = player.global_position - global_position
	cur_direction = cur_direction.normalized()
	character_movement()


func _on_hurtbox_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent is Player:
		parent.start_taking_damage()


func _on_hurtbox_area_exited(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent is Player:
		parent.stop_taking_damage()

func _process(_delta: float) -> void:
	taking_damage_process()
	if cur_health <= 0:
		queue_free()
