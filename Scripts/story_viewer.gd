extends Control

@onready var viewport_texture = $SubViewport.get_texture()
@onready var texture_rect_2 =  $TextureRect2 # Second pass rect

@onready var displayChar := $%DisplayChar
@onready var textChar := $%TextChar
	
@onready var btArr = [%Opt1, %Opt2, %Opt3]
var availableReply : Array[path]
	
var display := AtlasTexture.new()
var story := Global.selectedDialouge

func _ready() -> void:
	texture_rect_2.texture = viewport_texture
	_hideAll()
	
	%TextChar1.text = ""
	
	if story == null:
		%TextChar.text = "no dialouge loaded, please select one in settings"
		return

	display.set_atlas(story.display)
	display.set_region(Rect2(0,0,story.displayRect,story.displayRect))
	
	#setups story
	var chosenPath = story._begin() as path
	if chosenPath == null:
		%TextChar.text = "I don't wanna talk to right now, sorry );"
		%TextChar1.text = "oh sorry, bye"
		return
		
	
	%TextChar.text = chosenPath.response
	
	#use this logic to connect the signals to your main scripts
	for x in chosenPath.signals:
		pass
	chosenPath._emitG()
	
	_emote(chosenPath.emote)
	
	_options(chosenPath._decision())
	
	#signals passed to here with the decision
	
	

func _on_leave_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/homeScreen.tscn")
	pass # Replace with function body.


func _emote(region:Vector2i):
	display.region.position = Vector2((Global.selectedDialouge.displayRect*region).clamp(Vector2i(0,0),Vector2i(256,256)))
	displayChar.texture = display

func _reply(rp : path):
	if rp._reply() == null:
		textChar.text = "I'm done"
		return
		
	var chosenPath = rp._reply() as path
	_emote(chosenPath.emote)
	textChar.text = chosenPath.response
	
	#sends to buttons
	#print(chosen.response,"response ")
	_options(chosenPath._decision())

func _hideAll():
	for x in btArr:
		x.text = ""
		x.hide()
		
func _options(opt:Array[path]):
	availableReply = opt
	var cont = 0
	
	_hideAll()
	
	for x in opt:
		if cont > 2:
			return
		btArr[cont].text = x.response
		btArr[cont].show()
		cont += 1

func _on_opt_3_pressed() -> void:
	availableReply[2]._emitG()
	display.region.position = Vector2((Global.selectedDialouge.displayRect*availableReply[2].emote).clamp(Vector2i(0,0),Vector2i(256,256)))
	%DisplayChar1.texture = display
	_hideAll()
	_reply(availableReply[2])
	pass # Replace with function body.


func _on_opt_2_pressed() -> void:
	availableReply[1]._emitG()
	display.region.position = Vector2((Global.selectedDialouge.displayRect*availableReply[1].emote).clamp(Vector2i(0,0),Vector2i(256,256)))
	%DisplayChar1.texture = display
	_hideAll()
	_reply(availableReply[1])
	pass # Replace with function body.


func _on_opt_1_pressed() -> void:
	availableReply[0]._emitG()
	display.region.position = Vector2((Global.selectedDialouge.displayRect*availableReply[0].emote).clamp(Vector2i(0,0),Vector2i(256,256)))
	%DisplayChar1.texture = display
	_hideAll()
	_reply(availableReply[0])
	pass # Replace with function body.
