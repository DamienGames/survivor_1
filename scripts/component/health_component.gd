class_name HealthComponent
extends Node

signal health_changed(current: int, max: int)
signal died
signal damaged(amount: int)
signal healed(amount: int)

@export var max_health: int = 100

var current_health: int = 100
var _is_dead := false

func _ready() -> void:
	max_health = max(max_health, 1)
	current_health = clamp(current_health, 0, max_health)
	_emit_health_changed()

func take_damage(amount: int) -> void:
	if amount <= 0 or _is_dead:
		return
	amount = max(amount, 0)
	current_health = clamp(current_health - amount, 0, max_health)
	damaged.emit(amount)
	_emit_health_changed()
	if current_health == 0:
		_die()

func heal(amount: int) -> void:
	if amount <= 0 or _is_dead:
		return
	var before := current_health
	current_health = clamp(current_health + amount, 0, max_health)
	var real_heal := current_health - before
	if real_heal > 0:
		healed.emit(real_heal)
		_emit_health_changed()

func increase_max(amount: int, restore: bool = false):
	if amount <= 0:
		return
	max_health += amount
	if restore:
		current_health = max_health
		healed.emit(max_health)
	_emit_health_changed()

func restore_full():
	if _is_dead:
		return
	var heal_amount = max_health - current_health
	current_health = max_health
	if heal_amount > 0:
		healed.emit(heal_amount)
	_emit_health_changed()

func is_alive() -> bool:
	return not _is_dead

func is_full() -> bool:
	return current_health == max_health

func _die():
	if _is_dead:
		return
	_is_dead = true
	died.emit()

func _emit_health_changed():
	health_changed.emit(current_health, max_health)
