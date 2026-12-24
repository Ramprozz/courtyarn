class_name CharacterScript extends CharacterBody2D

@export var anim: AnimationPlayer

@export var speed := 300.0
##time to start and stop walking. in proportion to speed
@export var movement_ease := 5

@onready var mov_ease_amount := speed / movement_ease

var cur_direction: Vector2

@export var max_health := 5

@export var healthbar: TextureProgressBar

var cur_health: int

@export var i_time := 1.

var attack_in_contact_with: Array[CharacterScript]

var taking_damage := 0

var invincible := false


func _ready() -> void:
	cur_health = max_health
	if !healthbar: return
	healthbar.max_value = max_health
	update_healthbar()

func character_movement():
	if cur_direction:
		velocity = velocity.move_toward(cur_direction * speed, mov_ease_amount)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, mov_ease_amount)
	
	move_and_slide()

func take_damage(amount: int = 1):
	cur_health -= amount
	if healthbar: update_healthbar()

func start_taking_damage(amount: int = 1):
	taking_damage = amount

func stop_taking_damage():
	taking_damage = 0

func taking_damage_process():
	if taking_damage > 0 and !invincible:
		take_damage(taking_damage)
		invincible = true
		await get_tree().create_timer(i_time).timeout
		invincible = false

func knockback_from(from: Vector2, force: float):
	var dir := (global_position - from).normalized()
	knockback_dir(dir, force)

func knockback_dir(dir: Vector2, force: float):
	if invincible: return
	velocity += dir*force

#func damage_all_contacted():
#	for c in attack_in_contact_with:
#		c.take_damage()

func update_healthbar():
	healthbar.value = cur_health
	#print("curhealth eh ", cur_health)
