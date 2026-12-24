class_name Player extends CharacterScript

@export var anim: AnimationPlayer
@export var tesoura_anim: AnimationPlayer
@export var turn_pivot: Node2D


func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	cur_direction = Vector2(Input.get_axis("left", "right"), Input.get_axis("up", "down"))
	character_movement()
	
	if cur_direction.x < 0:
		turn_pivot.scale.x = -1.
	else:
		turn_pivot.scale.x = 1.
	
	if cur_direction.length() > 0.01:
		anim.play("walk_right")
	else:
		anim.play("idle")
	
	if Input.is_action_just_pressed("attack"):
		attack()
	print(cur_health)

func attack():
	pass
	#tesoura_anim.play()#TODO anim name





func _on_hurtbox_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent is Enemy:
		parent.start_taking_damage()


func _on_hurtbox_area_exited(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent is Enemy:
		parent.stop_taking_damage()

func _process(_delta: float) -> void:
	taking_damage_process()
