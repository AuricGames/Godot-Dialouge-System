extends Resource
class_name dialouge

#essentially the conversation starter, dialouge head
#contains alot of possible paths randomly chosen by the bot based on probability and context

@export var conditions : Dictionary[String,bool]

@export var filepath : StringName
@export var display : AtlasTexture = AtlasTexture.new()
@export var displayRect: int = 64
@export var displayMargin: int = 0

@export var text: String = "default"
@export var dialougePaths: Array[path]

var chosen : path

func _init(atlas: CompressedTexture2D = preload("res://Assets/Character portraits.png")) -> void:
	display.set_atlas(atlas)
	

func _begin():
	var validDia : Array[path] = []
	for x in dialougePaths:
		if x.dependencies._valid():
			validDia.append(x)
	#end if no possible, maybe basic person doesn't wanna talk to you right now
	if validDia.size() == 0:
		print("no valid paths found")
		return null
		
	#between 100 and 0
	var roll = randf()*100
	#shuffle so that random low probs could happen
	validDia.shuffle()
	for x in validDia:
		if(x.probability > roll):
			chosen = x
			print("chose ", chosen.response)
			return x
			
	#not caught in rolls
	validDia.sort_custom(chosen._sortPath)
	chosen = validDia.front()
	print("bad rolls")
	return chosen
	

func _addPath(pAdd : path):
	dialougePaths.append(pAdd)

func _chat() -> String:
	if chosen:
		#exit no viable
		# Switching this to local script Global.emit_signal("emote",chosen.emote)
		chosen._emitG()
		return chosen._chosen()
	return "I don't wanna talk to right now, sorry );"

#returns null if failure
func is_true(statement : String):
	if !conditions.has(statement):
		printerr("failure to find ",statement)
		return null
	#print(worldDict.get(statement)," hmm")
	return conditions.get(statement)
