extends Button

@export var icon_color_smart: Color
@export var icon_hovered_smart: Color
@export var icon_pressed_smart: Color

@export var tween_time: float

# SCRAPPED FOR TIME
func _ready() -> void:
	button_down.connect(_on_button_down)
	button_up.connect(_on_button_up)
	mouse_entered.connect(_on_button_hovered)
	mouse_exited.connect(_on_button_exited)

func _on_button_down() -> void:
	get_theme_stylebox("wave_progress_ui")
	pass # Transition from hovered to pressed

func _on_button_up() -> void:
	pass # Transition from pressed to hovered

func _on_button_hovered() -> void:
	pass # Transition from color to hovered

func _on_button_exited() -> void:
	pass # Transition from hovered to color
