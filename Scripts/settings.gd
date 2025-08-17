extends Control

@export var dialougeArr : Dictionary[String,dialouge]

func _on_add_file_pressed() -> void:
	%addDialouge.popup()
	pass # Replace with function body.


func _on_add_dialouge_file_selected(filepath: String) -> void:
	if !load(filepath) is dialouge:
		printerr("not valid filepath try again")
		return
	
	dialougeArr.set(filepath,load(filepath))
	_updateDialouges()
	pass # Replace with function body.

#resets the dialouges box and add all the loaded dialouges
func _updateDialouges():
	%Dialouges.text = "Dialouges : \n"
	for x in dialougeArr:
		%Dialouges.text += str(dialougeArr.get(x).text," \n")
		Global.selectedDialouge = dialougeArr.get(x)


func _on_leave_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/homeScreen.tscn")
	pass # Replace with function body.
