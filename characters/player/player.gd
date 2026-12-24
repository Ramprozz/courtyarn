class_name Player extends CharacterScript



func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	cur_direction = Vector2(Input.get_axis("left", "right"), Input.get_axis("up", "down"))
	character_movement()
