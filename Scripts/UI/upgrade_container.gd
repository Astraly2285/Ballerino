extends Control
@export var data: world_data

var upgrade_amount: int = 3
const PICK_UPGRADE_SAMPLE = preload("res://Scenes/UI/pick_upgrade_sample.tscn")


@onready var container_with_upgrades: HBoxContainer = $PanelContainer/Container/Container_with_Upgrades

var abilities:Array[PackedScene] 

func _ready() -> void:
	print_tree()
	start_upgrade_selection()

func start_upgrade_selection():
	abilities = data.ability_pool.duplicate()
	show_upgrades()
	get_tree().paused = true

func show_upgrades():
	for i in range(min(upgrade_amount, abilities.size())):
		if abilities.is_empty():
			break
		
		var upgrade_card = PICK_UPGRADE_SAMPLE.instantiate() # eine einzelne Card (Template) wird initialisiert
		
		var random_index = randi() % abilities.size()
		#var ability_scene:PackedScene = abilities[random_int_in_abilities]
		var ability_scene:PackedScene = abilities.pop_at(random_index)
		if ability_scene == null:
			push_warning("null ability found in ability_pool!")
		
		var ability_instance:Node2D = ability_scene.instantiate()
		
		upgrade_card.get_node("Title").text = ability_instance.card_title
		upgrade_card.get_node("Description").text = ability_instance.card_description
		upgrade_card.get_node("TextureRect").texture = ability_instance.card_texture
		
		#Button behaviour
		var button = upgrade_card.get_node("Button")
		button.pressed.connect(func(): _upgrade_got_picked(ability_instance))
		button.text = "Choose this one"
		button.process_mode = Node.PROCESS_MODE_ALWAYS
		
		container_with_upgrades.add_child(upgrade_card)
		#button.pressed.connect(func(): _upgrade_got_picked(ability_instance))

func _upgrade_got_picked(picked_ability):
	get_tree().root.get_node("World").get_node("Player").add_child(picked_ability)
	get_tree().paused = false
	queue_free()
