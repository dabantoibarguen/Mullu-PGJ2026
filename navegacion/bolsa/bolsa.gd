extends CanvasLayer

var pez_en_bolsa = preload("res://navegacion/bolsa/pez_en_bolsa.tscn")

@onready var selectionBar = $Selector/ScrollContainer/HBoxContainer
@onready var container = $ScrollContainer/GridContainer

var exclude = {} # No sets in godot, use a dict

var cur_bag = {}

signal menu_closed(target_scene: String)

func _ready() -> void:
	var buttons = selectionBar.get_children()
	for button in buttons:
		# [0] Desc, [1] Smallest Caught, [2] Biggest Caught, [3] Total Caught, [4]Rarity , [5] Jarra png]  
		if not(button.name in Global.encycPescados) or Global.encycPescados[button.name][3] == 0:
			button.disabled = true
		else:
			button.get_child(0).self_modulate.a = 1
			button.pressed.connect(filter.bind(button))

func filter(button):
	var f_name = button.name
	if f_name not in exclude or !exclude[f_name]:
		exclude[f_name] = true
		button.get_child(0).self_modulate.a = 0.2
	else:
		exclude[f_name] = false
		button.get_child(0).self_modulate.a = 1
	for item in container.get_children():
		if item.get_meta("type") == f_name:
			item.visible = !exclude[f_name]

func populate(bolsa):
	for key in bolsa:
		var img = Global.encycPescados[key][5]
		for data in bolsa[key]:
			var pez = pez_en_bolsa.instantiate()
			pez.set_meta("type", key)
			pez.texture = load(img)
			pez.get_child(0).text = str(data[0]) + " cm\n" + str(data[1]) + " puntos"
			container.add_child(pez)

	
func close():
	menu_closed.emit()
	queue_free()
	
func _input(ev: InputEvent) -> void:
	if ev is InputEventKey and ev.is_pressed():
		if ev.keycode == KEY_ESCAPE:
			close()
