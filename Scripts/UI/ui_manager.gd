extends Control

@export var next_wave_button: Button
@export var health_bar: ProgressBar
@onready var player = get_tree().get_first_node_in_group("Player")

func _ready() -> void:
	EventBus.wave_start.connect(_on_wave_start)
	EventBus.wave_complete.connect(_on_wave_complete)
	EventBus.player_take_damage.connect(_on_player_take_damage)

func _on_wave_start():
	next_wave_button.visible = false

func _on_wave_complete():
	next_wave_button.visible = true

func _on_player_take_damage():
	var player_health_component = player.find_child("HealthComponent")
	health_bar.value = (float)(player_health_component.health) / (float)(player_health_component.max_health)
