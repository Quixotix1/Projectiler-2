extends Control

enum MenuState {
	IN_GAME,
	WAITING,
	SHOPPING
}

@export var next_wave_button: Button
@export var health_bar: ProgressBar
@export var wave_progress_tracker: VSliderPro

@export var wave_menu_items: Control
@export var game_over_menu_items: Control

@onready var player = get_tree().get_first_node_in_group("Player")

var current_state = MenuState.WAITING

func _ready() -> void:
	wave_progress_tracker.visible = false
	
	EventBus.wave_start.connect(_on_wave_start)
	EventBus.wave_complete.connect(_on_wave_complete)
	EventBus.player_take_damage.connect(_on_player_take_damage)
	EventBus.enemy_dies.connect(_on_enemy_death)
	EventBus.game_over.connect(_on_game_over)

func _on_wave_start():
	_cycle_state()
	
	wave_progress_tracker.visible = true
	next_wave_button.visible = false
	
	await get_tree().process_frame
	
	wave_progress_tracker.kill_slide()
	wave_progress_tracker.tick_count = WaveInfoTracker.remaining_enemies + 1
	wave_progress_tracker.max_value = WaveInfoTracker.remaining_enemies
	wave_progress_tracker.value = WaveInfoTracker.remaining_enemies

func _on_wave_complete():
	await get_tree().process_frame # Start function at the next frame
	await wave_progress_tracker.value_tween.finished
	
	_cycle_state()
	
	wave_progress_tracker.visible = false
	next_wave_button.visible = true

func _on_player_take_damage():
	var player_health_component = player.find_child("HealthComponent")
	health_bar.value = (float)(player_health_component.health) / (float)(player_health_component.max_health)

func _on_enemy_death():
	wave_progress_tracker.set_value_slide(-1)

func _cycle_state():
	if current_state == MenuState.WAITING:
		current_state = MenuState.IN_GAME
	if current_state == MenuState.IN_GAME:
		current_state = MenuState.WAITING

func _on_game_over():
	wave_menu_items.hide()
	game_over_menu_items.show()

func _on_retry_button_pressed() -> void:
	Spawner.clear_spawner()
	get_tree().reload_current_scene()
