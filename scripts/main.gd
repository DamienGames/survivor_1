extends Node2D
@export var current_scene: Node = null	
@export_file("*.tscn") var initial_scene_path: String

@onready var scene_container: Control = $SceneContainer
@onready var scene_component: SceneComponent = $SceneComponent

const GAME_OVER = preload("res://scenes/world/game_over.tscn")

func _ready() -> void:
	change_scene(initial_scene_path)
	var player = current_scene.find_child("Player")
	player.connect("died", Callable(self, "_on_player_died"))
	
func change_scene(path: String) -> void:
	if current_scene:
		current_scene.queue_free()
	var scene = load(path).instantiate()
	scene_component.spawn_player(scene)
	scene_container.add_child(scene)
	current_scene = scene

func _on_player_died() -> void:
	change_scene("res://scenes/world/game_over.tscn")
	current_scene.restart.connect(Callable(self, "_on_restart_pressed"))

func _on_restart_pressed() -> void:
	change_scene(initial_scene_path)
	var player = current_scene.find_child("Player")
	player.connect("died", Callable(self, "_on_player_died"))
