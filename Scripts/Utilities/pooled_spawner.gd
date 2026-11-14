class_name PooledSpawner

extends Node3D

@export var packed_scene: PackedScene
@export var parent: Node
@export var pool_size: int = 5400

var object_pool: Array[Node3D]

func _ready() -> void:
	for i in range(pool_size):
		var new_object = packed_scene.instantiate()
		new_object.position = Vector3.ZERO
		new_object.rotation = Vector3.ZERO
		object_pool.append(new_object)

func spawn_scene(in_position: Vector3, in_rotation: Vector3, _unused) -> bool:
	var object = null
	for item in object_pool:
		if not item.is_inside_tree():
			item.position = in_position
			item.rotation = in_rotation
			parent.add_child(item)
			item.set_process(true)
			item.set_physics_process(true)
			item.show()
			object = item
			break
	
	return object != null
