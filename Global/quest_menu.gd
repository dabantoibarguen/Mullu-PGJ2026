extends CanvasLayer

@onready var container = $"ScrollContainer/Main Container"

signal menu_closed(target_scene: String)

func _ready() -> void:
	var quests = Quests.cur_quests.keys()
	var quest_boxes = container.get_children()
	var i = 0
	for quest in quests:
		setupQuest(quest, quest_boxes[i])
		i += 1

func setupQuest(quest, quest_box):
	var vbox = quest_box.get_child(0)
	var hbox = vbox.get_child(0)
	hbox.get_child(1).text = quest
	vbox.get_child(2).text = Quests.quest_types[quest][0]
	
func close():
	menu_closed.emit()
	queue_free()

func showDesc(descPath):
	var descBox = get_node(descPath)
	descBox.visible = true
	
func hideDesc(descPath):
	var descBox = get_node(descPath)
	descBox.visible = false

func _input(ev: InputEvent) -> void:
	if ev is InputEventKey and ev.is_pressed():
		if ev.keycode == KEY_ESCAPE:
			close()
