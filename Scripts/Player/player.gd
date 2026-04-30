extends CharacterBody2D
class_name Player

@export var data: PlayerData

# Attack and Bullet
const PLAYER_BULLET = preload("res://Scenes/Player/player_bullet.tscn")
@onready var timer: Timer = $AttackTimer
@onready var bullet_spawnpoint: Marker2D = $Bullet_Spawnpoint

# Stats
var speed: float
var maxhealth: int

# Animation
@onready var model: AnimatedSprite2D = $Model


func get_input():
	var input_direction = Input.get_vector("left","right","up","down")
	velocity = input_direction * speed

func _ready() -> void:
	speed = data.speed
	maxhealth = data.max_health
	model.play("idle")

func _physics_process(_delta: float) -> void:
	get_input()
	move_and_slide()

### Attack
func attack():
	spawn_bullet()

func _on_timer_timeout() -> void:
	attack()

func spawn_bullet():
	var bulletinstance = PLAYER_BULLET.instantiate()
	bulletinstance.global_position = bullet_spawnpoint.global_position
	get_tree().current_scene.add_child(bulletinstance)
###

func player_dies():
	get_tree().paused = true
	var game_over_scene = preload("res://Scenes/UI/Game_Over.tscn")
	var game_over = game_over_scene.instantiate()
	get_tree().root.add_child(game_over)
