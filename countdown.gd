extends AnimatedSprite2D

@onready var crank = $"../handcrank"

func _ready() -> void:
	frame = 0

func _process(delta: float) -> void:
	frame = crank.crank
