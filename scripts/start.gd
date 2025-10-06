extends Node2D

func _ready() -> void:
	State.room_number = 0

func _process(delta):
	if Input.is_action_just_pressed("space"):
		Ambience._play_ambience()
		get_tree().change_scene_to_file("res://scenes/start.tscn")
