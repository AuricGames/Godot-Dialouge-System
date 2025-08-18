extends Control



func _on_viewer_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/story_viewer.tscn")
	pass # Replace with function body.


func _on_setting_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Settings.tscn")
	pass # Replace with function body.


func _on_editor_pressed() -> void:
	
	get_tree().change_scene_to_file("res://Scenes/storyEditor.tscn")
	pass # Replace with function body.


func _on_exit_pressed() -> void:
	get_tree().quit()
	pass # Replace with function body.
