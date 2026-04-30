extends Node

var maxhealth: float = 100
var currenthealth: float 
@onready var healthbar: ProgressBar = $"../Healthbar"

func _ready() -> void:
	maxhealth = get_parent().data.max_health
	currenthealth = maxhealth
	healthbar.max_value = maxhealth

func _physics_process(_delta: float) -> void:
	healthbar.value = self.currenthealth # hier könnte man für performance auch
	# mit Signalen und Nodes arbeiten?

func take_damage(amount: float):
	currenthealth -= amount
	if  (currenthealth <= 0):
		if self.get_parent().is_in_group("Enemy"):
			get_parent().give_exp()
		if self.get_parent().is_in_group("Player_Group"):
			player_dies()
		self.get_parent().queue_free()
	
func heal(amount: float):
	if (currenthealth+ amount <= maxhealth):
		currenthealth += amount
	else:
		currenthealth = maxhealth
	
func kill(): # falls ziel sterben soll
	pass

func player_dies():
	get_parent().player_dies()
