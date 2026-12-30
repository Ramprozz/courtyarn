class_name Enemy extends CharacterScript

@export var pivot: Node2D
##force to repel from other enemies
@export var repel_from_enemies_force := 13

var enemies_touching: Array[Enemy]

@export var sight_distance := 1000.

@export var knockback_force := 1000.


func _physics_process(_delta: float) -> void:
	
	for et in enemies_touching:
		velocity += (global_position - et.global_position).normalized() * repel_from_enemies_force
	
	var player := get_tree().get_first_node_in_group("Player")
	
	if !player: anim.play("idle"); return
	
	if (player.global_position - global_position).length() > sight_distance:
		anim.play("idle"); return
	
	
	# Get the input direction and handle the movement/deceleration.
	cur_direction = player.global_position - global_position
	cur_direction = cur_direction.normalized()
	character_movement()
	
	if cur_direction.length() > 0:
		if anim.current_animation != "walk":
			anim.play("walk")
	else:
		if anim.current_animation != "idle":
			anim.play("idle")
	
	if cur_direction.x > 0:
		pivot.scale.x = 1
	if cur_direction.x < 0:
		pivot.scale.x = -1
	

func _on_hurtbox_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent is Player:
		parent.start_taking_damage()
		parent.knockback_from(global_position, knockback_force, true)
	
	if parent is Enemy:
		enemies_touching.append(parent)


func _on_hurtbox_area_exited(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent is Player:
		parent.stop_taking_damage()
	
	if parent is Enemy:
		enemies_touching.erase(parent)

func _process(_delta: float) -> void:
	taking_damage_process()

func die():
	queue_free()
