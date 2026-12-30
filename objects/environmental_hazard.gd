extends Area2D

@export var knockback_force: float = 900.
@export var damage: float = 1
@export var enemies_can_pass: bool = false

#func _ready() -> void:
	#if !enemies_can_pass:
	#	var staticbody = StaticBody2D.new()
	#	add_child(staticbody)
	#	var collshapes = find_children("*", "CollisionShape2D")
	#	for c in collshapes:
	#		var cc = c.duplicate()
	#		staticbody.add_child(cc)
	#	staticbody.collision_mask = 8
	#	staticbody.collision_layer = 16

func _on_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent is Player:
		parent.start_taking_damage(damage)
		parent.knockback_from(global_position, knockback_force)
		print('uhhhhhh')


func _on_area_exited(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent is Player:
		parent.stop_taking_damage()
