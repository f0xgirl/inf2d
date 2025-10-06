extends Node

 # TODO: Add funcotionality for player to go between points
@onready var sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	sprite.visible = false
