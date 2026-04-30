extends CharacterBody2D
class_name Enemy
@export var data: EnemyData

@onready var timer: Timer = $AttackTimer
@onready var bullet_spawnpoint: Marker2D = $Bullet_Spawnpoint

@export var bounciness: float = 1.1

var attack_speed: float 

var movement_speed: float
var change_direction_interval: float = 2.0
var direction:= Vector2.ZERO
var change_timer: Timer

func _ready() -> void:
	movement_speed = data.movement_speed
	init_attack_timer()
	
	init_movement_timer()

func _physics_process(delta: float) -> void:
	velocity = direction * movement_speed
	move_and_slide()
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal()) * bounciness

##### ATTACKING
func init_attack_timer():
	attack_speed = data.attack_speed
	timer.wait_time = attack_speed

func attack():
	spawn_bullet()

func _on_timer_timeout() -> void:
	attack()

func spawn_bullet():
	var bulletinstance = data.weapon.instantiate()
	bulletinstance.position = bullet_spawnpoint.global_position
	get_tree().current_scene.add_child(bulletinstance)

func give_exp():
	var world = get_tree().root.get_node("World")
	world.get_exp(data.exp_reward)
######

##### RANDOM MOVEMENT
func _pick_new_direction():
	'''
	var all_directions = [
		Vector2.LEFT,
		Vector2.RIGHT,
		Vector2.UP,
		Vector2.DOWN,
		Vector2.ZERO,
	]
	direction = all_directions[randi() % all_directions.size()]
	'''
	var angle = randf() * TAU #360grad
	direction = Vector2.RIGHT.rotated(angle).normalized()


func init_movement_timer():
	_pick_new_direction() # initial
	change_timer = Timer.new()
	change_timer.wait_time = change_direction_interval
	change_timer.autostart = true
	change_timer.one_shot = false
	add_child(change_timer)
	change_timer.timeout.connect(_pick_new_direction)
