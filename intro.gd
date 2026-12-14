extends AnimatedSprite2D

var timer: float= 0

func _ready() -> void:
	pass
	
func _process(delta: float) -> void:
	print (timer)
	if frame == 14:
		timer += delta
	if timer > 4:
		get_tree().change_scene_to_file("res://level_1.tscn")
		
