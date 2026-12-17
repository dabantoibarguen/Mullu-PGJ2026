extends Node2D

@export var patterns: Array[Curve2D] = []

@onready var path = $Path2DCaptura
@onready var follow = $Path2DCaptura/PathFollowCaptura
@onready var fishCaptura = $Path2DCaptura/PathFollowCaptura/Pecaito

var moving = false

func moveFish(time, reverse):
	if !moving:
		var tween = create_tween()
		if reverse:
			follow.progress_ratio = 1
			tween.tween_property(follow, "progress_ratio", 0, time)
		else: 
			follow.progress_ratio = 0
			tween.tween_property(follow, "progress_ratio", 1, time)
		moving = true
		await tween.finished
		moving = false
	
	
func _input(ev: InputEvent) -> void:
	if ev is InputEventKey and ev.is_pressed() and !moving:
		var reverse = false
		if ev.keycode == KEY_1:
			# Up to down
			path.curve = patterns[0]
			moveFish(1, false)
			fishCaptura.flip_h = false

		elif ev.keycode == KEY_2:
			# Down to up
			path.curve = patterns[0]
			moveFish(1, true)
			fishCaptura.flip_h = true

		elif ev.keycode == KEY_3:
			# Left to right
			path.curve = patterns[1]
			moveFish(1, false)
			fishCaptura.flip_h = false

		elif ev.keycode == KEY_4:
			# Right to left
			path.curve = patterns[1]
			moveFish(1, true)
			fishCaptura.flip_h = true
			
		
