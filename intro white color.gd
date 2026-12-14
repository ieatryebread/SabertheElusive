extends Control

@onready var animation = $AnimatedSprite2D

func _ready() -> void:
	animation.play()
	
func _process(delta: float) -> void:
	pass
