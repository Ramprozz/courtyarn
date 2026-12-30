class_name Player extends CharacterScript


@export_subgroup("nodes")
@export var turn_pivot: Node2D
@export var tesoura: Tesoura
@export var shapehitbox: ShapeCast2D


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
	
	if Input.is_action_just_pressed("attack"):
		attack()
	
	if Input.is_action_just_pressed("attack_mouse"):
		attack(true)
	
	#print(cur_health)
	

#func return_tesoura():
#	get_tree().create_tween().tween_property(tesoura, "transform", tesoura_transform, tesoura_return_time)

func attack(mouse: bool = false):
	
	attack_direction = last_dir
	
	if mouse:
		attack_direction = (get_global_mouse_position() - global_position).normalized()
	
	tesoura.attack(attack_direction)
	
	#if last_dir.x > 0:
	#	tesoura.rotation_degrees = 90
	#	attack_direction = Vector2.RIGHT
	#elif last_dir.x < 0:
	#	tesoura.rotation_degrees = -90
	#	attack_direction = Vector2.LEFT
	#elif last_dir.y < 0:
	#	tesoura.rotation_degrees = 0
	#	attack_direction = Vector2.UP
	#elif last_dir.y > 0:
	#	tesoura.rotation_degrees = 180
	#	attack_direction = Vector2.DOWN
	
	#tesoura_anim.stop()
	#tesoura_anim.play("swipe_attack")
	#await tesoura_anim.animation_finished
	#tesoura_anim.play("RESET")
	
	#tesoura.rotation_degrees = 0






func _process(_delta: float) -> void:
	taking_damage_process()

func die():
	get_tree().reload_current_scene()

#func _on_tesoura_animation_player_animation_finished(anim_name: StringName) -> void:
#	if anim_name == "swipe_attack" and tesoura_returns:
#		pass#return_tesoura()
