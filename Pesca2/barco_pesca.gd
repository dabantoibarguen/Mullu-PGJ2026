extends CharacterBody2D

@onready var fishingCircle = %FishingCollision

var circleCenter
var circleRadius

var speed = 350

func _ready() -> void:
	circleCenter = fishingCircle.global_position
	circleRadius = fishingCircle.shape.radius
	global_position = circleCenter + Vector2(0, circleRadius*0.85)
		
func _physics_process(delta: float) -> void:
	if Global.tutorial_index == 3:
		return
	
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	# Follow the mouse or finger press
	var mouse_pos = get_global_mouse_position()
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and global_position.distance_to(mouse_pos) > 3:
		direction = global_position.direction_to(mouse_pos)
	
	velocity = direction * speed * delta
	
	move_and_collide(velocity)
	
	var offset = global_position - circleCenter
	
	if offset.length() > circleRadius:
		# Pull the position straight back onto the circle's edge
		global_position = circleCenter + offset.normalized() * circleRadius
	
	
