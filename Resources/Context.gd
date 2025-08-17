extends Resource
class_name context

@export var root : dialouge 
@export var keys : Dictionary[String,bool] = {}

#only valid if all true
func _valid() -> bool:
	#print(keys.keys(),"keys ",keys.values()," values","first key is",keys.get(0))
	var val := 0
	for x in keys.keys():
		#print(x,"keys keys",keys.get(x))
		if root.is_true(x) != keys.get(x):
			
			val += 1
	return val == 0

func _addKey(toAdd:String,state:bool):
	keys.set(toAdd,state)
	
func _removeKey(toRemove:String):
	keys.erase(toRemove)

func _to_string() -> String:
	var strx := ""
	#print(keys)
	for x in keys:
		strx += x + " is " + str(keys.get(x))

	return strx
