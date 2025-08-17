extends Resource
class_name path

@export var response : String
@export var children : Array[path] # possible reactions depending on context
@export var probability : int = 100 #0-100,chance that this response becomes available
@export var dependencies : context = context.new() #maybe another resource
@export var emote := Vector2i(0,0)

var continuation : Array[path]
@export var signals : Dictionary[String,bool]

signal emoting
signal options

func _init(par : dialouge = dialouge.new()) -> void:
	dependencies.root = par

#decider for next path, gives 3 paths
func _decision():
	var validDia : Array[path] = []
	#print_stack()
	#print(children)
	for x in children:
		if x != null && x.dependencies._valid():
			validDia.append(x)
	#end if no possible, maybe basic person doesn't wanna talk to you right now
	if validDia.size() == 0:
		print("no valid paths found")
		_end()
		return 
		
	#between 100 and 0
	var roll = randf()*100
	#shuffle so that random low probs could happen
	validDia.shuffle()
	for x in validDia:
		
		if(x.probability > roll) && continuation.size() <= 3:
			continuation.append(x)
	
	#if in continuation already
	for x in continuation:
		validDia.erase(x)		
	
	#not caught in rolls
	validDia.sort_custom(_sortPath)
	
	for x in validDia:
		if(continuation.size() <= 3):
			continuation.append(x)
	
	if continuation.size() < 3:
		#print("bad rolls")
		pass
		
	#emit
	options.emit(continuation)

#for the npc to reply
func _reply():
	var validDia : Array[path] = []
	for x in children:
		if x.dependencies._valid():
			validDia.append(x)
	#end if no possible, maybe basic person doesn't wanna talk to you right now
	#this'll crash lol
	if validDia.size() == 0:
		print("no valid paths found")
		return null
		
		
	#npc emotes, I guess I'll just do the players emote in another place like the buttons
	
	#any signals will customize what they do later
	_emitG()
	
		
	#between 100 and 0
	var roll = randf()*100
	#shuffle so that random low probs could happen
	validDia.shuffle()
	for x in validDia:
		if(x.probability > roll):
			#could roll these together they have duplicates
			emoting.emit(x.emote)
			return x
			
	#not caught in rols
	validDia.sort_custom(_sortPath)
	print("bad rolls")
	
	#replace these with normal signals
	#will programatically connect signals on dialouge loading to some framework
	emoting.emit(validDia.front().emote)
	return validDia.front()
	

func _end():
	print("dialouge ends here")

func _chosen() -> String:
	#print("hmm I think this broken",)
	_decision()
	return response

func _addChild(aChild : path):
	children.append(aChild)
	
func _removeChild(aChild : path):
	children.erase(aChild)
	
func _emitG():
	for x in signals:
		emit_signal(signals.get(x))

#utility
func _sortPath(a:path,b:path) -> bool:
	return a.probability < b.probability
