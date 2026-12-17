extends CanvasLayer

@onready var selectionBar = $Selector/ScrollContainer/HBoxContainer

func _ready() -> void:
	var buttons = selectionBar.get_children()
	for button in buttons:
		# [0] Desc, [1] Smallest Caught, [2] Biggest Caught, [3] Total Caught, [4]Rarity , [5] Jarra png]  
		if not(button.name in Global.encycPescados) or Global.encycPescados[button.name][3] == 0:
			button.disabled = true
		else:
			button.pressed.connect(selection.bind(button))

func selection(button):
	# [0] Desc, [1] Smallest Caught, [2] Biggest Caught, [3] Total Caught, [4]Rarity , [5] Jarra png]
	var pescData = Global.encycPescados[button.name]
	button.get_child(0).self_modulate.a = 1
	

func close():
	queue_free()
	
func _input(ev: InputEvent) -> void:
	if ev is InputEventKey and ev.is_pressed():
		if ev.keycode == KEY_ESCAPE:
			close()
