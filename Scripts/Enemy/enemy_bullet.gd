extends Node2D

@export var data: EnemyWeaponData

var bullet_speed: float
var bullet_damage: float

var direction: Vector2 = Vector2.LEFT

func _ready() -> void:
	bullet_damage = data.bullet_damage
	bullet_speed = data.bullet_speed

func _physics_process(delta: float) -> void:
	position += direction * bullet_speed * delta
	self.rotate(0.05)

func _on_body_entered(body: Node2D) -> void:
	if body.has_node("Health"):
		body.get_node("Health").take_damage(bullet_damage)
		self.queue_free()
