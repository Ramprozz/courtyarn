extends Area2D

@export var confiner_scene: PackedScene
@onready var confiner: PhantomCameraConfiner2D

func activate_confiner():
	confiner = confiner_scene.instantiate()
	confiner.player_path = get_tree().get_first_node_in_group("Player").get_path()
	confiner.pcam_path = get_tree().get_first_node_in_group("pcam").get_path()
	confiner.region_paths.append(get_path())
	add_child(confiner)

func deactivate_confiner():
	confiner.queue_free()
	#get_tree().get_first_node_in_group("pcam").follow_target = get_tree().get_first_node_in_group("Player")

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		activate_confiner()
		#get_viewport().get_camera_2d().cur_camera_bounds = self

func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		deactivate_confiner()
		#print("TRIED TO DEACTIVATE")
