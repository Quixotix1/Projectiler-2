class_name FireCommand

extends Command

func _init():
	pass

func execute(actor: Object = null):
	# TO-DO: Should spawn dynamically based on active bullet
	Spawner.spawn_scene(
		Constants.SCENE_PATHS.plain_bullet,
		actor.gun_object.global_position, 
		Vector3(0, actor.rotation.y + actor.gun_anchor.rotation.y, 0)
	)
