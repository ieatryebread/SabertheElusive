extends Area2D
# code is only ".." because var is in its parent node
@onready var level = get_tree().get_first_node_in_group("level_manager")
@onready var animation = $tube_sprite
@onready var TubeValve = $"TubeValve"
var mouse_inside = false
var valve_closed: bool = true


func _ready() -> void:
	animation.play("default")


func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if valve_closed:
				if mouse_inside: 
					valve_closed = false
					animation.play("unscrew")
					level.cranklevel -= 1
					TubeValve.play()

func _on_mouse_entered() -> void:
	mouse_inside = true
func _on_mouse_exited() -> void:
	mouse_inside = false
