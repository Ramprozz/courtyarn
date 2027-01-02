extends Area2D

@export var knockback_force: float = 900.
@export var damage: float = 1
@export var enemies_can_pass: bool = false

@export_subgroup("nodes")
@export var collisionshapes: Array[CollisionShape2D]
@export var shapecastTemplate: ShapeCast2D

var shapecasts: Array[ShapeCast2D]

func _ready() -> void:
	generateShapecasts()
	

func generateShapecasts():
	for c in collisionshapes:
		var shapecast := ShapeCast2D.new()
		if collisionshapes.find(c) <= 0:
			shapecast = shapecastTemplate
		else:
			add_child(shapecast)
		shapecast.shape = c.shape
		shapecast.transform = c.transform
		shapecasts.append(shapecast)

func _on_area_entered(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent is Player:
		sting(parent)

func sting(player: Player):
	player.start_taking_damage(int(damage))
	
	for s in shapecasts:
		s.enabled = true
		s.force_shapecast_update()
		if !s.is_colliding(): continue
		print('uhhhhhh')
		player.knockback_from(s.get_collision_point(0), knockback_force)
		s.enabled = false

func _on_area_exited(area: Area2D) -> void:
	var parent = area.get_parent()
	if parent is Player:
		parent.stop_taking_damage()
