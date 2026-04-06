extends Area2D
class_name HurtboxComponent

signal hurt(damage: int, from: Node)  # quando leva dano
signal blocked(from: Node)            # se bloquear/parar o ataque
signal invincible_started
signal invincible_ended

@export var parent: Node
@export var health_component: NodePath
@export var is_invincible: bool = false

var damage_number_scene = preload("res://scenes/UI/damage_number.tscn")
var _health: HealthComponent

func _ready():
	if health_component != NodePath():
		_health = get_node(health_component)
	area_entered.connect(_on_area_entered)

# Receber dano
func take_hit(damage: int, from: Node) -> void:
	if _health and not is_invincible:
		var final_damage
		damage -= randi_range(0, parent.config.defense)		
		final_damage = clamp(damage, 0, 9999)
		_health.take_damage(final_damage)
		show_damage_number(final_damage)
		emit_signal("hurt", final_damage, from)
		
func show_damage_number(damage: int):
	var dmg = damage_number_scene.instantiate()
	get_tree().current_scene.add_child(dmg)    
	dmg.global_position = global_position
	dmg.setup(damage, randi_range(0,1) > 0)

#Ativar invencibilidade (ex: durante dodge ou após ser atingido)
func set_invincible(active: bool, duration: float = 0.0) -> void:
	is_invincible = active
	if active:
		emit_signal("invincible_started")
		if duration > 0:
			await get_tree().create_timer(duration).timeout
			set_invincible(false)
	else:
		emit_signal("invincible_ended")

#Checar se ainda pode levar dano
func can_be_hit() -> bool:
	return not is_invincible and _health and not _health.is_dead()
	
# Chamado quando uma hitbox entra na hurtbox
func _on_area_entered(area: Area2D) -> void:
	if is_invincible:
		emit_signal("blocked", area)
		return
	if area is HitboxComponent:
		take_hit(area.damage, area)
