extends Polygon2D

const ENEMY = preload("res://Scenes/Enemy/enemy.tscn")
const GOBLIN_MAGE = preload("res://Scenes/Enemy/goblin_mage.tscn")
const KNIGHT = preload("res://Scenes/Enemy/knight.tscn")

@onready var spawn_timer: Timer = $Spawn_Timer
@onready var wave_enhancer_timer: Timer = $Wave_Enhancer_Timer

@export var Enemyarray: Array
@export var wait_time: float

# Punkte aus Polygone die benötigt werden, Polygone: 0, 1, 2, 3
# Die Spawnarea stellt ein Rechteck dar.
var x0 = Vector2()
var x3 = Vector2()
var y3 = Vector2()
var y2 = Vector2()
var rndPoint: Vector2

func _ready() -> void:
	spawn_timer.wait_time = wait_time
	Enemyarray.push_back(ENEMY)
	Enemyarray.push_back(GOBLIN_MAGE)
	Enemyarray.push_back(KNIGHT)
	# Festlegen der Koordinaten
	x0 = self.polygon[0].x
	x3 = self.polygon[3].x
	y3 = self.polygon[3].y
	y2 = self.polygon[2].y
	
func _on_spawn_timer_timeout() -> void:
	spawnEnemy()

func spawnEnemy():
	randomize_spawnpoints()
	var enemy_instance = Enemyarray[randomize_enemies()].instantiate()
	#var enemy_instance = ENEMY.instantiate()
	enemy_instance.position = Vector2(rndPoint.x,rndPoint.y)
	add_child(enemy_instance)

func randomize_spawnpoints():
	var posX = randf_range(x0, x3)
	var posY = randf_range(y3, y2)
	rndPoint = Vector2(posX,posY)
	return rndPoint

func randomize_enemies():
	var count_enemy_variants = Enemyarray.size()
	return (randi() % count_enemy_variants)


func _on_wave_enhancer_timer_timeout() -> void:
	if spawn_timer.wait_time != 0.3:
		spawn_timer.wait_time -= 0.1
