class_name ProjectileComponent extends Node2D

@export var config: ProjectileConfig
@export var move_speed := 600.0
@export var drag_factor := 10.0
@export var laser = preload("res://scenes/weapons/laser.tscn")

var current_velocity := Vector2.ZERO
var laser_instance

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	laser_instance = laser.instantiate()
	add_child(laser_instance)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	laser_instance.is_casting = Input.is_action_pressed("fire_weapon")
