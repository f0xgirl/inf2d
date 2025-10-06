extends Node2D

var random = RandomNumberGenerator.new()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		var num
		num = random.randi_range(1, 4)
		print(num)
		match num:
			1:
				get_tree().change_scene_to_file("res://scenes/room_1.tscn")
			2:
				get_tree().change_scene_to_file("res://scenes/room_2.tscn")
			3:
				get_tree().change_scene_to_file("res://scenes/room_3.tscn")
			4:
				get_tree().change_scene_to_file("res://scenes/room_4.tscn")
			5:
				get_tree().change_scene_to_file("res://scenes/room_5.tscn")
			6:
				get_tree().change_scene_to_file("res://scenes/room_6.tscn")
