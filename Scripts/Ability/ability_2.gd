extends Node2D
@onready var sprite_2d: Sprite2D = $Sprite2D # Referenz
const ABILITY_2_BULLET = preload("res://Scenes/Ability/ability_2_bullet.tscn")

@export var card_texture: Texture2D
@export var card_title: String = "ability 1"
@export var card_description: String = "Description of ability 1"

@onready var attack_timer: Timer = $Attack_Timer

var bullet_spawnpoint: Node2D

func _ready() -> void:
	if card_texture:
		sprite_2d.texture = card_texture
	bullet_spawnpoint = get_parent().get_node("Bullet_Spawnpoint")

func spawn_bullet():
	var bulletinstance = ABILITY_2_BULLET.instantiate()
	bulletinstance.global_position = bullet_spawnpoint.global_position
	get_tree().current_scene.add_child(bulletinstance)


func _on_attack_timer_timeout() -> void:
	spawn_bullet()
