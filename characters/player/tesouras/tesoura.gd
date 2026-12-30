class_name Tesoura extends Node2D

@export var damage := 1.
@export var knockback := 600.

@export var animations: Array[String]




@export_subgroup("nodes")
@export var anim: AnimationPlayer

var attack_direction: Vector2

@export_subgroup("animated")
@export var is_in_cooldown: bool

var forward := Vector2.UP


func attack(dir: Vector2):
	if is_in_cooldown: return
	attack_direction = dir
	look_at(global_position + attack_direction.rotated(-forward.angle()))
	anim.stop()
	anim.play(animations[0])

func _on_hurtbox_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent is Enemy:
		parent.knockback_dir(attack_direction, knockback, true)
		parent.start_taking_damage()


func _on_hurtbox_area_exited(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent is Enemy:
		parent.stop_taking_damage()
