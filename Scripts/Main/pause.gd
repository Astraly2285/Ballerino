extends CanvasLayer

func _on_restart_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Main/world.tscn")
	get_tree().paused = false
	self.queue_free()

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_main_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/UI/main_menu.tscn")
	get_tree().paused = false
	queue_free()

func _on_resume_button_pressed() -> void:
	get_tree().paused = false
	queue_free()
