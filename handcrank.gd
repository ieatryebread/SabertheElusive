extends Area2D


@onready var level = get_tree().get_first_node_in_group("level_manager")
@onready var CrankNoise = $"CrankNoise"
var crank: int = 0
var holdingcrank: bool = false
var mouse_inside: bool = false
var timer: float = 0.0


func _physics_process(_delta):
	if level.cranklevel > 0:
		if crank > 9:
			holdingcrank = false
			CrankNoise.stop()
	if holdingcrank and crank < 11:
		if mouse_inside:
			timer += .02
			crank = int(timer)
			rotation += .015


func _on_mouse_shape_exited(shape_idx: int) -> void:
	mouse_inside = false


func _on_mouse_shape_entered(shape_idx: int) -> void:
	mouse_inside = true
	

func _input(event):
	if mouse_inside:
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT:
					holdingcrank = event.pressed
					if event.pressed:
						CrankNoise.play()
					else:
						CrankNoise.stop()
