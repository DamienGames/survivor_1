class_name PlayerController extends CharacterBody2D

signal died
@export var config: PlayerConfig
@onready var animation_tree: AnimationTree = $Animation/AnimationTree
@onready var playback = animation_tree["parameters/WalkStateMachine/playback"]
@onready var progress_bar: TextureProgressBar = $UI/TextureProgressBar

var input_vector: Vector2 = Vector2.ZERO
var facing_direction: Vector2 = Vector2.DOWN

func _ready():
	progress_bar.value = config.max_hp
	animation_tree.active = true

func _physics_process(delta: float) -> void:	
	# INPUT
	input_vector.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	input_vector.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	
	# MOVIMENTO
	velocity = input_vector.normalized() * config.speed
	move_and_slide()
	
	# Atualiza direção
	if input_vector != Vector2.ZERO:
		facing_direction = input_vector.normalized()	
	
	# BLEND
	animation_tree.set("parameters/WalkStateMachine/Walk/blend_position", input_vector.normalized())
	animation_tree.set("parameters/WalkStateMachine/Idle/blend_position", facing_direction.normalized())
	animation_tree.set("parameters/WalkStateMachine/Attack/blend_position", facing_direction.normalized())

	if playback.get_current_node() != "Attack":
		if input_vector == Vector2.ZERO:
			playback.travel("Idle")
		else:
			playback.travel("Walk")
	
	# ATAQUE
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		playback.travel("Attack")

func _on_hurtbox_component_hurt(damage: int, from: Node) -> void:
	progress_bar.value -= damage # Replace with function body.

func _on_health_component_died() -> void:
	died.emit();
