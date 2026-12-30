extends Control

func _on_keyboard_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/game.tscn")
	



func _on_pudding_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/mini.tscn")
