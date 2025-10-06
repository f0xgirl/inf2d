extends Node
var room_number = 0
@onready var brightness: CanvasModulate = $CanvasModulate
var hide = false
var mm_active = false


func add():
	room_number += 1

func darken():
	pass

func monster_spawn():
	var random = RandomNumberGenerator.new()
	var random_num = random.randi_range(1, 100)
	if random_num < 30:
		mm_active = true
	else:
		mm_active = false
	return mm_active
