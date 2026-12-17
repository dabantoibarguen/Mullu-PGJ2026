extends CanvasLayer

@onready var fishingCircle = %FishingCollision
@onready var fish = $Pecao
@onready var target = $AntiPecao

var circleCenter
var circleRadius
var min_radius = 70 # Hard coded atm. The center area. Can be a % eventually

var targetFish = Vector2(400,250)
var antiTarget = Vector2(400,250)

func _ready() -> void:
	circleCenter = fishingCircle.global_position
	circleRadius = fishingCircle.shape.radius
	fish.global_position = circleCenter - Vector2(0, circleRadius*0.85)
	target.global_position = circleCenter + Vector2(0, circleRadius*0.85)
	
	var move_timer = Timer.new()
	move_timer.wait_time = 2 # Replace with frequency from fish
	
	move_timer.timeout.connect(fish_target)
	
	add_child(move_timer)
	move_timer.start()
	fish_target()


func _physics_process(delta: float) -> void:
	fish.global_position = fish.global_position.move_toward(targetFish, 100*delta)
	target.global_position = target.global_position.move_toward(antiTarget, 100*delta)


func fish_target():
	var random_dist = sqrt(randf_range(min_radius ** 2, circleRadius ** 2))
	var random_angle := randf() * TAU # TAU is PI * 2
	
	targetFish = circleCenter + Vector2.from_angle(random_angle) * random_dist
	antiTarget = 2 * circleCenter - targetFish
	
