extends GraphEdit

var Content : dialouge = Global.selectedDialouge

var selected_nodes = {}
var parent_nodes : Array[pathNode] = []

func _ready() -> void:
	get_menu_hbox().reparent(%SaveDialog)
	get_menu_hbox().reparent(%addNewNode)
	get_menu_hbox().reparent(%Leave)
	
	if Content == null:
		printerr("Content not loaded, will initiate")
		Content = dialouge.new()

	var cont = 1
	for x in Content.dialougePaths:
		
		
		var new := pathNode.new(Content,x)
		parent_nodes.append(new)
		new.set_slot(0, false, 0, Color(1,1,1), true, 0, Color(1,1,1))
		add_child(new)
		
		_recurPath(new)

func _recurPath(node : pathNode):
	var cont = 1
	for x in node.pValue.children:
		cont +=1 
		var new := pathNode.new(Content,x)
		var parCountOut := node.get_output_port_count()
		add_child(new)
		#new.set_slot(new.get_input_port_count(), true, 0, Color(1,1,1), true, 0, Color(1,1,1))
		print(node.name," parent node, ",new.name)
		connect_node(node.name,0,new.name,0,true)
		
		#uh don't write looping paths ig
		_recurPath(new)
		

func _on_save_dialog_pressed() -> void:
	%SaveMenu.popup()
	
	pass # Replace with function body.

func _on_connection_request(from_node, from_port, to_node, to_port):
	connect_node(from_node, from_port, to_node, to_port)
	print(from_node," - - ",get_node(NodePath(from_node)))
	var fn = get_node(NodePath(from_node)) as pathNode
	var tn = get_node(NodePath(to_node)) as pathNode
	
	if parent_nodes.find(tn):
		parent_nodes.erase(tn)
		#print("removing weaker")
	
	fn.pValue._addChild(tn.pValue)

#add and delete logic, v basic
func _on_Graph_node_selected(node):
	selected_nodes[node] = true

func _on_Graph_node_unselected(node):
	selected_nodes[node] = false

#deleting not available currently because I don't have it
func _on_delete_nodes_request(_nodes: Array[StringName]) -> void:
	print("deleting selected nodes")
	for node in selected_nodes.keys():
		if selected_nodes[node]:
			#node = node as pathNode
			#removes the path connections from parent, and will set children connections as dialouges until neutered
			#node.queue_free()
			pass
	selected_nodes = {}
	pass # Replace with function body.



func _on_save_menu_file_selected(pathTo: String) -> void:
	var toSave := dialouge.new()
	toSave.display = Content.display
	toSave.text = pathTo
	for x in parent_nodes:
		toSave._addPath(x.pValue)
		
	ResourceSaver.save(toSave,pathTo)
	print("saved Successfully")


func _on_add_new_node_pressed() -> void:
	var newNode = pathNode.new(Content,path.new(Content))
	parent_nodes.append(newNode)
	add_child(newNode)
	newNode.position_offset = scroll_offset
	pass # Replace with function body.


#non-functional add later
func _on_disconnection_request(from_node: StringName, from_port: int, to_node: StringName, to_port: int) -> void:
	print("testing disconnection")
	pass # Replace with function body.


func _on_leave_pressed() -> void:
	_on_save_menu_file_selected("AUTOSAVE")
	get_tree().change_scene_to_file("res://Scenes/homeScreen.tscn")
	pass # Replace with function body.
