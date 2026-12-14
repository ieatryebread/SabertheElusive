extends AnimatedSprite2D

@onready var holdingcrank = $"../handcrank"
@onready var crank = $"../handcrank"

func _ready():
	frame = 0
	pause()
	
func _process(delta: float) -> void:
	if holdingcrank.holdingcrank and crank.crank < 11:
		if holdingcrank:
			play("default")		
	else:
		pause()
