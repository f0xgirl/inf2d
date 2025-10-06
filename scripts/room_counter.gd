extends CanvasLayer


@onready var label: Label = $Control/MarginContainer/VBoxContainer/HBoxContainer/Label

func _ready():
	label.text = "Rooms: " + str(State.room_number)
	
