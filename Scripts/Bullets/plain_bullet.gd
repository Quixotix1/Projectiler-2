extends Bullet

func _enter_tree() -> void:
	# TO-DO: Debug values should be removed
	damage = 10.0
	travel_speed = 15.0
	lifespan = 3.0
	
	$destruction_timer.wait_time = lifespan
	
	var velocity_vector_2 = Vector2(travel_speed, 0).rotated(rotation.y)
	velocity.x = velocity_vector_2.x
	velocity.z = velocity_vector_2.y

func _process(delta: float) -> void:
	position.x -= velocity.z * delta
	position.z -= velocity.x * delta

# TO-DO: delete
func _on_destruction_timer_timeout() -> void:
	# queue_free()
	hide()
	set_physics_process(false)
	set_process(false)
	get_parent().remove_child(self)
