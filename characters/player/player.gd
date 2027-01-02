class_name Player extends CharacterScript


@export_subgroup("nodes")
@export var turn_pivot: Node2D
@export var tesoura: Tesoura
@export var attack_buffer: Timer


var last_dir: Vector2
var attack_direction: Vector2

#@export_subgroup("tesoura_return")
#@export var tesoura_returns: bool = true
#@export var tesoura_return_time: float = 1.
#var tesoura_transform: Transform2D


func _ready() -> void:
	#tesoura_transform = tesoura.transform

	character_ready()

func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	cur_direction = Vector2(Input.get_axis("left", "right"), Input.get_axis("up", "down"))
	if cur_direction.length() != 0:
		last_dir = cur_direction.normalized()
	character_movement()
	
	if cur_direction.x < 0:
		turn_pivot.scale.x = -1.
	elif cur_direction.x > 0:
		turn_pivot.scale.x = 1.
		
	
	
	if cur_direction.length() > 0.01:
		anim.play("walk_right")
	else:
		anim.play("idle")
	
	process_attack_direction()
	
	if !tesoura.is_in_cooldown:
		if Input.is_action_just_pressed("attack")\
				or Input.is_action_just_pressed("attack_mouse") \
				or !attack_buffer.is_stopped():
			attack()
			attack_buffer.stop()
	else:
		if Input.is_action_just_pressed("attack")\
				or Input.is_action_just_pressed("attack_mouse"):
			attack_buffer.start()
	
	#print(attack_buffer.time_left)
	
	
	#print(cur_health)

func process_attack_direction():
	if Input.is_action_just_pressed("attack"):
			attack_direction = last_dir
	if Input.is_action_just_pressed("attack_mouse"):
			attack_direction = (get_global_mouse_position() - global_position).normalized()

#func return_tesoura():
#	get_tree().create_tween().tween_property(tesoura, "transform", tesoura_transform, tesoura_return_time)

func attack():
	tesoura.attack(attack_direction)


func _process(_delta: float) -> void:
	taking_damage_process()

func die():
	get_tree().reload_current_scene()

#func _on_tesoura_animation_player_animation_finished(anim_name: StringName) -> void:
#	if anim_name == "swipe_attack" and tesoura_returns:
#		pass#return_tesoura()
