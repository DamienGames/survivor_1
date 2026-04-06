extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var progress_bar: ProgressBar = $UI/ProgressBar
@onready var detection: Node = $Components/DetectionComponent
@onready var collision_shape: CollisionShape2D = find_child("CollisionShape2D", true, false)

var config := preload("res://resources/enemy/greenslime.tres")
var stop_distance = 15.0
var slow_distance = 30.0

func _ready() -> void:
	progress_bar.value = config.max_health
	
func _physics_process(delta: float) -> void:	
	var player = get_tree().get_first_node_in_group("player")
	if(player):
		var distance = global_position.distance_to(player.global_position)

		if distance >= 20:
			var direction = (player.global_position - global_position).normalized()    
			var separation_force := Vector2.ZERO
			for other in get_tree().get_nodes_in_group("enemies"):
				if other == self:
					continue			
				var dist = global_position.distance_to(other.global_position)
				if dist < 20:
					separation_force += (global_position - other.global_position).normalized()
			velocity = (direction + separation_force * 2).normalized() * config.speed 
			move_and_slide()
		
func _on_hurtbox_component_hurt(damage: int, from: Node) -> void:
	progress_bar.value -= damage

func _on_health_component_died() -> void:
	set_physics_process(false)
	await get_tree().create_timer(1).timeout
	queue_free()
