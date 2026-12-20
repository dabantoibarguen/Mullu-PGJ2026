extends CanvasLayer

@onready var navBtn = $Nav
@onready var pescaBtn = $Psc
@onready var buceoBtn = $Bco

@onready var energyText = $EnergyL
@onready var fishLabel = $PescaoL
@onready var mulluLabel = $MulluL

@onready var container = $Cont
@onready var questMenu = %Quests

@onready var tempBall = $Temp

# var max = 48 # hard coded

func _ready() -> void:
	Quests.new_quests.connect(update_quest_menu)
	Quests.quest_progressed.connect(update_progress)
	
func _on_nav_pressed() -> void:
	get_tree().current_scene.menu_nav()

func _on_psc_pressed() -> void:
	get_tree().current_scene.menu_psc()


func _on_bco_pressed() -> void:
	get_tree().current_scene.menu_bco()

func time_change(time):
	print(time) # PENDING



func update_energy(energy):
	energyText.text = str(energy)
	
func update_fish(fish):
	fishLabel.text = str(fish)
		
func update_mullu(mullu):
	mulluLabel.text = str(mullu)


func _on_volver_pressed() -> void:
	get_tree().current_scene.main.end_navigation()


func _on_controles_pressed() -> void:
	get_tree().current_scene.main.display_controls()

## Quest menu

func _on_cont_mouse_entered() -> void:
	container.custom_maximum_size = Vector2(-1, 9999)

func _on_cont_mouse_exited() -> void:
	container.custom_maximum_size = Vector2(-1, 50)

func fit_text(label, min_size: int = 4, max_size: int = 48) -> void:
	var font: Font = label.get_theme_font("font")
	var best: int = min_size

	while min_size <= max_size:
		var mid: int = (min_size + max_size) / 2
		var text_size: Vector2 = font.get_multiline_string_size(label.text, label.horizontal_alignment, label.size.x, mid)
		
		if text_size.x <= label.size.x and text_size.y <= label.size.y:
			best = mid
			min_size = mid + 1
		else:
			max_size = mid - 1

	label.add_theme_font_size_override("font_size", best)

func update_progress():
	var quests = Quests.cur_quests.keys()
	var i = 0
	for node in questMenu.get_children():
		var prog_bar = node.get_node("Bar")
		var cur_val = node.get_node("Current")
		var quest_info = Quests.cur_quests[quests[i]]
		prog_bar.value = quest_info[0]
		cur_val.text = "/".join(quest_info.slice(0, 2)) # Cleaner than concat imo. Splic is exclusive
		fit_text(cur_val)
		i += 1

func update_quest_menu():
	var quests = Quests.cur_quests.keys()
	var i = 0
	for node in questMenu.get_children():
		var txt_label = node.get_node("Name")
		var prog_bar = node.get_node("Bar")
		var cur_val = node.get_node("Current")
		txt_label.text = quests[i]
		fit_text(txt_label)
		var quest_info = Quests.cur_quests[quests[i]]
		var min = quest_info[0]
		var max = quest_info[1]
		prog_bar.value = min
		prog_bar.max_value = max
		cur_val.text = "/".join([min, max])
		fit_text(cur_val)
		i += 1
