extends Node2D

@onready var Doorsound = $"DoorSound"
@onready var camera = $"../camera"
@onready var level = get_tree().get_first_node_in_group("level_manager")
@onready var handcrank = $"../handcrank"
# this code looks diferent from the one above the animation is on the same node
@onready var animation = $"../door/door_animation"

var unlocked:bool = false

func _ready() -> void:
	unlocked = false
	animation.frame = 1
	animation.play("idle")
	
func _process(delta: float) -> void:
	if handcrank.crank == 11:
		unlocked = true
		
	if animation.animation == "open" and animation.frame == 11 :
				unlocked = false
				if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
					get_tree().change_scene_to_file(level.nextlevel)




func _on_door_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
			if unlocked:
				if event is InputEventMouseButton:
					if event.button_index == MOUSE_BUTTON_LEFT:
						camera.trigger_shake()
						Doorsound.play()
						animation.play("open")
