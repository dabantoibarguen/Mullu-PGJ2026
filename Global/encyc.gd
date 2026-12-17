extends CanvasLayer

@onready var selectionBar = $Selector/ScrollContainer/HBoxContainer
@onready var jarra = $Jarra
@onready var desc = $Description
@onready var info = $Info
@onready var params = $Params

var prevButton # None at first

signal menu_closed(target_scene: String)


func _ready() -> void:
	var buttons = selectionBar.get_children()
	for button in buttons:
		# [0] Desc, [1] Smallest Caught, [2] Biggest Caught, [3] Total Caught, [4]Rarity , [5] Jarra png]  
		if not(button.name in Global.encycPescados) or Global.encycPescados[button.name][3] == 0:
			button.disabled = true
		else:
			button.pressed.connect(selection.bind(button))

func selection(button):
	if prevButton:
		prevButton.get_child(0).self_modulate.a = 0.2
	# [0] Desc, [1] Smallest Caught, [2] Biggest Caught, [3] Total Caught, [4]Rarity , [5] Jarra png]
	var pescData = Global.encycPescados[button.name]
	button.get_child(0).self_modulate.a = 1
	
	desc.text = pescData[0]
	
	info.text = ("Más pequeño capturado: " + str(pescData[1]) + "\n\n" +
				"Más grande capturado: " + str(pescData[2]) + "\n\n" +
				"Total capturado: " + str(pescData[3])
				)
	
	jarra.texture = load(pescData[5])
	
	prevButton = button

func close():
	menu_closed.emit()
	queue_free()
	
func _input(ev: InputEvent) -> void:
	if ev is InputEventKey and ev.is_pressed():
		if ev.keycode == KEY_ESCAPE:
			close()
