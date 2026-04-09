class_name PlayerConfig extends Resource

@export var max_hp: float = 100
@export var damage: int = 10
@export var defense: int = 5
@export var evasion: float = 1.0
@export var speed: float = 120
@export var attack_speed: float = 1.0
@export var attack_range: float = 1.0
@export var level: int = 1
@export var xp: int = 0
@export var weigth: float = 0
@export var type: types = types.MELEE

enum types {
	MAGIC,
	MELEE,
	RANGED
}
