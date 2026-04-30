extends Node2D

@export var data: PlayerData
@export var bullet_speed: float = 200
@export var bullet_damage: float = 25

var direction: Vector2 = Vector2.RIGHT

func _ready() -> void:
	bullet_damage = data.damage
	bullet_speed = data.speed

func _physics_process(delta: float) -> void:
	position += direction * bullet_speed * delta
	self.rotate(30)

func _on_body_entered(body: Node2D) -> void:
	if body.has_node("Health"):
		body.get_node("Health").take_damage(bullet_damage)
		self.queue_free()
