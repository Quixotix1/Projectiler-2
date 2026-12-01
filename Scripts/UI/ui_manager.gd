extends Control

enum MenuState {
	IN_GAME,
	WAITING,
	SHOPPING
}

@export var next_wave_button: Button
@export var health_bar: ProgressBar
@export var wave_progress_tracker: VSlider

@onready var player = get_tree().get_first_node_in_group("Player")

var current_state = MenuState.WAITING

func _ready() -> void:
	wave_progress_tracker.visible = false
	
	EventBus.wave_start.connect(_on_wave_start)
	EventBus.wave_initialized.connect(_on_wave_init)
	EventBus.wave_complete.connect(_on_wave_complete)
	EventBus.player_take_damage.connect(_on_player_take_damage)
	EventBus.enemy_dies.connect(_on_enemy_death)

func _on_wave_start():
	_cycle_state()
	
	wave_progress_tracker.visible = true
	next_wave_button.visible = false

func _on_wave_init():
	wave_progress_tracker.tick_count = WaveInfoTracker.current_wave + 1
	wave_progress_tracker.max_value = WaveInfoTracker.current_wave
	wave_progress_tracker.value = WaveInfoTracker.current_wave

func _on_wave_complete():
	_cycle_state()
	
	wave_progress_tracker.visible = false
	next_wave_button.visible = true

func _on_player_take_damage():
	var player_health_component = player.find_child("HealthComponent")
	health_bar.value = (float)(player_health_component.health) / (float)(player_health_component.max_health)

func _on_enemy_death():
	wave_progress_tracker.value -= 1

func _cycle_state():
	if current_state == MenuState.WAITING:
		current_state = MenuState.IN_GAME
	if current_state == MenuState.IN_GAME:
		current_state = MenuState.WAITING
