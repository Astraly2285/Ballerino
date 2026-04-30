extends Resource

class_name EnemyData

@export var max_health: int = 100
@export var exp_reward: int = 10
@export var movement_speed: float = 100
@export var attack_speed: float = 1.0
@export var damage: int = 5
@export var can_shoot: bool = false

@export var weapon: PackedScene
@export var death_animation: PackedScene #Todo
