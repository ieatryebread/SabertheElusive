extends Camera2D

@export var max_shake: float = 10.0
@export var shake_fade: float = 10.0
@export var shake_speed: float = 0.0
var timer: float = 0.0
var breathing_movement:bool= true
var _shake_strength: float = 0.0

func _ready() -> void:
	breathing_movement = true
	timer = 0.0

func trigger_shake() -> void:
	_shake_strength = max_shake


func _process(delta: float) -> void:
	print(timer)
	if _shake_strength == max_shake:
		timer += delta * .5
	if timer > 0:
		_shake_strength = lerp(_shake_strength, 0.0, shake_fade * .2)
		offset  = Vector2(randf_range(-_shake_strength, _shake_strength),randf_range(-_shake_strength,_shake_strength))
	if timer > .4:
		_shake_strength = 0.0
		timer = 0.0
