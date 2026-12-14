extends Node2D

@export var cranklevel = 1
@export var gamelevel = 2
@export var nextlevel:String ="res://level_2.tscn"
var unlocked: bool = false


func _ready() -> void:
	pass
	
func _process(_delta: float) -> void:
	if cranklevel < 1:
		pass
		
	
	
