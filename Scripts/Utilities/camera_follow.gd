extends Marker3D

# TO-DO: The player reference could likely be optimized
@export var player: Node3D
@export var camera_offset: float
@export var camera_offset_time: float

var camera_tween: Tween
var camera_is_offset = false

func _toggle_camera():
	if camera_tween and camera_tween.is_running():
		return
	camera_tween = create_tween()
	var relative_camera_offset = -camera_offset if camera_is_offset else camera_offset
	camera_tween.tween_property($Camera3D, "position:y", relative_camera_offset, camera_offset_time).as_relative().from_current().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	camera_is_offset = not camera_is_offset

func _process(delta: float) -> void:
	if not player:
		return
	global_position = player.global_position
	global_rotation.y = player.global_rotation.y
	
	if Input.is_action_just_pressed("toggle_camera"):
		_toggle_camera()
