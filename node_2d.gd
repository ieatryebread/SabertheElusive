extends Control

func _on_start_pressed():
	print ("start pressed")
	get_tree().change_scene_to_file("res://intro.tscn")
