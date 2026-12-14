extends Area2D

@onready var level = get_tree().get_first_node_in_group("level_manager")
@onready var animation = $AnimatedSprite2D
@onready var TubeValve = $"TubeValve"
var mouse_inside = false
var lighton: bool = true


func _ready() -> void:
	pass

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
				if mouse_inside: 
					if lighton:
						animation.play("default")
						
						lighton = false
						level.cranklevel-=1
					else:
						animation.play("back")
						lighton = true
						level.cranklevel+=1

func _process(delta: float) -> void:
	pass

func _on_mouse_entered() -> void:
	mouse_inside = true
func _on_mouse_exited() -> void:
	mouse_inside = false
