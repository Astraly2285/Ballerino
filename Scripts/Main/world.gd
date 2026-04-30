extends Node
class_name World
@export var data: world_data

### Level and Exp
@onready var expbar: ProgressBar = $Camera2D/Expbar
var exp_value = 0
var max_exp_value = 50
var current_level = 1
var exp_label: Label

### Levelup
const PICK_SCREEN = preload("res://Scenes/UI/Pick_Screen.tscn")
@onready var ui: CanvasLayer = $UI

### Animation
@onready var lightning: AnimatedSprite2D = $Lightning

func _ready():
	randomize()
	exp_label = expbar.get_node("Label")
	expbar.value = exp_value
	expbar.max_value = max_exp_value
	lightning.play("idle")

func _process(_delta: float) -> void:
	expbar.value = exp_value
	expbar.max_value = max_exp_value
	update_exp_label() ### Beobachten wegen Performance... eventuelle Lösung mit Signals

func level_up():
	current_level += 1
	if exp_value > max_exp_value:
		var stored = exp_value - max_exp_value
		exp_value = 0
		exp_value += stored
	else:
		exp_value = 0
	max_exp_value *= 1.5
	upgrade_after_level_up()

func upgrade_after_level_up():
	var pick_screen = PICK_SCREEN.instantiate()
	ui.add_child(pick_screen)

func get_exp(amount: int):
	exp_value += amount
	if exp_value >= max_exp_value:
		level_up()

func update_exp_label():
	#exp_label.text = "Level: "+ str(current_level)+ " Exp: " + str(expbar.value) + "/"+ str(expbar.max_value)
	exp_label.text = "Level: %s Exp: %s/%s" % [String.num(current_level,0), String.num(expbar.value, 0), String.num(expbar.max_value, 0)]

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"): # usually Esc
		if not get_tree().paused:
			_pause_game()
		else:
			_resume_game()

func _pause_game():
	get_tree().paused = true
	var pause_menu_scene = preload("res://Scenes/UI/Pause.tscn")
	var pause_menu = pause_menu_scene.instantiate()
	get_tree().root.add_child(pause_menu)

func _resume_game():
	get_tree().paused = false
	if get_tree().current_scene.has_node("Pause"):
		get_tree().current_scene.get_node("Pause").queue_free()
