extends Area2D

@onready var level = get_tree().get_first_node_in_group("level_manager")
@onready var lighton = get_parent()
@onready var animation =$AnimatedSprite2D

func _ready() -> void:
	if lighton.lighton:
		animation.frame = 0
	else:
		animation.frame
		

func _process(delta):
	print(level.cranklevel)
	if lighton.lighton:
		animation.frame = 0
		
	else:
		animation.frame =  1
		
