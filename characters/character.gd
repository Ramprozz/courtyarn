class_name CharacterScript extends CharacterBody2D

@export var speed := 300.0
##time to start and stop walking. in proportion to speed
@export var movement_ease := 5

@onready var mov_ease_amount := speed / movement_ease

var cur_direction: Vector2


func character_movement():
	if cur_direction:
		velocity = velocity.move_toward(cur_direction * speed, mov_ease_amount)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, mov_ease_amount)
	
	move_and_slide()
