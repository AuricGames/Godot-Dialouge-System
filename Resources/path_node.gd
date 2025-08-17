extends GraphNode
class_name pathNode

var pValue : path = path.new()
var text : Label = Label.new()
var prob : Label = Label.new()
var probSlider : HSlider = HSlider.new()
var emote : OptionButton = OptionButton.new()
var signals : MenuButton = MenuButton.new()
var signalMenu := signals.get_popup()
var depends := MenuButton.new()
var dependsMenu := depends.get_popup()
var input : LineEdit = LineEdit.new()
var control : Control = Control.new()

var charAtlas : AtlasTexture = AtlasTexture.new()

#maybe I should make it in the init take the pValue
func _init(parent:dialouge,pVal : path) -> void:
	if pVal == null:
		pVal = path.new(parent)
	
	#could probably like do this in just a newscene lol
	add_child(text)
	add_child(prob)	
	add_child(probSlider)
	add_child(emote)
	add_child(signals)
	add_child(depends)
	add_child(input)
	add_child(control)
	
	#naming or setup
	set_slot(0, true, 0, Color(1,1,1), true, 0, Color(1,1,1))
	title = str(pValue)
	pValue = pVal
	signals.text = "Signals"
	depends.text = "Context"
	probSlider.value = pValue.probability
	prob.text = str(pValue.probability,"%")
	text.text = pValue.response
	
	input.text = pValue.response
	#input.custom_minimum_size.y = 24
	
	#signals handling, I hate popupmenus /:
	var cont = 0
	for x in pValue.signals:
		signalMenu.add_check_item(x)
		signalMenu.set_item_checked(cont,pValue.signals.get(x))
		cont += 1
		
	cont = 0
	for x in pValue.dependencies.keys:
		dependsMenu.add_check_item(x)
		dependsMenu.set_item_checked(cont,pValue.dependencies.keys.get(x))
		cont += 1
	
	signalMenu.id_pressed.connect(_signalPressed)
	dependsMenu.id_pressed.connect(_dependPressed)
	probSlider.value_changed.connect(_slider)
	input.text_submitted.connect(_textChanged)
	emote.item_selected.connect(_emoteSelected)
	
	#emotes
	charAtlas.set_atlas(preload("res://Assets/Character portraits.png"))
	
	for i in range(4):
		for j in range(4):
			var texture = charAtlas.duplicate()
			texture.set_region(Rect2(i*parent.displayRect,j*parent.displayRect,parent.displayRect,parent.displayRect))
			emote.add_icon_item(texture,str(Vector2i(i,j)))
	
	emote.selected = (pValue.emote.y+(4*pValue.emote.x))
	
	
	#print(signalMenu.get_signal_list())
	#print("\n",signalMenu.get_signal_connection_list("id_pressed"))

	
func _addSignal(nameSignal : String):
	if !pValue.signals.has(nameSignal):
		signalMenu.add_check_item(nameSignal)
		pValue.signals.set(nameSignal,false)
		print("added checkbutton ",nameSignal)
		return
	printerr(nameSignal, " signal in use, try again")

func _removeSignal(nameSignal : String):
	if pValue.signals.has(nameSignal):
		print("can remove ",nameSignal)
		pValue.signals.erase(nameSignal)
		for x in range(signalMenu.item_count):
			print("signal menu ",x," ",signalMenu.get_item_language(x))
			if signalMenu.get_item_text(x).contains(nameSignal):
				signalMenu.remove_item(x)
				return
	printerr("item not found cannot remove signal")

func _addContext(nameContext :String):
	if !pValue.dependencies.keys.has(nameContext):
		dependsMenu.add_check_item(nameContext)
		pValue.dependencies._addKey(nameContext,false)
		#print("added checkbutton ",nameSignal)
		return
	printerr(nameContext, " context in use, try again")
	
func _removeContext(nameContext : String):
	if pValue.dependencies.keys.has(nameContext):
		pValue.dependencies.keys.erase(nameContext)
		#print("huh")
		for x in range(signalMenu.item_count):
			if signalMenu.get_item_text(x).contains(nameContext):
				signalMenu.remove_item(x)
				return
	printerr("item not found cannot remove context")

#connects pValue to signals
func _signalPressed(index : int):
	signalMenu.toggle_item_checked(index)
	var txt = signalMenu.get_item_text(index)
	if pValue.signals.has(txt):
		pValue.signals.set(txt,signalMenu.is_item_checked(index))
	#print(txt, " pressed at index ",index," with a value of ",signalMenu.is_item_checked(index))

func _dependPressed(index:int):
	dependsMenu.toggle_item_checked(index)
	var txt = dependsMenu.get_item_text(index)
	if pValue.dependencies.keys.has(txt):
		pValue.dependencies.keys.set(txt,dependsMenu.is_item_checked(index))
		#print(txt, " pressed at index ",index," with a value of ",dependsMenu.is_item_checked(index))

func _slider(val:int):
	prob.text = str(val,"%")
	pValue.probability = val

func _emoteSelected(idx : int):
		pValue.emote = Vector2i(idx/4,idx%4)

#will add a signal adder -sa, -sr removes signal
func _textChanged(newText:String):
	if newText.contains("-s") or newText.contains("-c"):
		if newText.contains("-sa"):
			_addSignal(newText.get_slice("-sa",1))
		elif newText.contains("-sr"):
			#print(newText.get_slice("-sr",1))
			#if newText.get_slice("-sr",1).contains("fuck"):
			#	print("failure")
			_removeSignal(newText.get_slice("-sr",1))
		elif newText.contains("-ca"):
			_addContext(newText.get_slice("-ca",1))
		elif newText.contains("-cr"):
			_removeContext(newText.get_slice("-cr",1))
		input.text = text.text
	else:
		text.text = newText
		pValue.response = newText
	pass
