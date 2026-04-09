class_name ProjectileConfig extends Resource

@export var scene: PackedScene
@export var area: float = 1.0
@export var knockback_force: float = 120
@export var penetration: int = 1
@export var speed: float = 1.0
@export var type: types = types.BULLET

enum types {
	BULLET,
	BOMB,
	LASER
}
