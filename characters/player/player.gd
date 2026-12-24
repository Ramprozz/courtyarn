class_name Player extends CharacterScript

@export var tesoura_anim: AnimationPlayer
@export var turn_pivot: Node2D
@export var tesoura: Node2D


@export var knockback_force := 600

var last_dir: Vector2
var attack_direction: Vector2

func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	cur_direction = Vector2(Input.get_axis("left", "right"), Input.get_axis("up", "down"))
	if cur_direction.length() != 0: last_dir = cur_direction.normalized()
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
	#print(cur_health)

func attack():
	
	attack_direction = last_dir
	print(attack_direction)
	tesoura.look_at(tesoura.global_position + attack_direction.rotated(PI/2))

	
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
	
	tesoura_anim.stop()
	tesoura_anim.play("swipe_attack")
	await tesoura_anim.animation_finished
	#tesoura_anim.play("RESET")
	
	#tesoura.rotation_degrees = 0




func _on_hurtbox_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent is Enemy:
		parent.knockback_dir(attack_direction, knockback_force)
		parent.start_taking_damage()


func _on_hurtbox_area_exited(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent is Enemy:
		parent.stop_taking_damage()

func _process(_delta: float) -> void:
	taking_damage_process()
