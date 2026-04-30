extends Node2D

@export var bullet_speed: float = 200
@export var bullet_damage: float = 15

@onready var model: Sprite2D = $Model

var direction: Vector2 = Vector2.RIGHT

func _physics_process(delta: float) -> void:
	position += direction * bullet_speed * delta
	self.rotate(0.1)

func _on_body_entered(body: Node2D) -> void:
	if body.has_node("Health"):
		body.get_node("Health").take_damage(bullet_damage)
		self.queue_free()
