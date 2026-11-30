@abstract class_name Enemy

extends CharacterBody3D

var dead = false
var target_velocity: Vector3

@export var bullets: Array[Node3D]
@export var speed: float
@onready var player = get_tree().get_first_node_in_group("Player")

func _attack() -> void:
	pass

func _update_movement(delta: float) -> void:
	pass

func _process(delta: float) -> void:
	if not player:
		return
	
	_attack()
	_update_movement(delta)

func die() -> void:
	# I do not understand why this runs twice, but this should protect it
	if dead:
		return
	dead = true
	
	WaveInfoTracker.remaining_enemies -= 1
	queue_free()
