extends CharacterBody2D




# THIS IS OUTDATED DO NOT USE PLEASE FOR THE LOVE OF GOD YOU IDIOT
















@onready var rush_timer: Timer = $rush
@onready var audio_idle: AudioStreamPlayer2D = $audio_idle
@onready var audio_active: AudioStreamPlayer2D = $audio_active
@onready var active: Timer = $active
@export var speed = 1000
var rush = false
var spawned

func _ready():
	#
	spawned = State.monster_spawn()
	if spawned == true:
		print("monster spawned")
		$audio_idle.play()
		$rush.start()

func _physics_process(delta: float) -> void:
	if rush == true and State.hide == false:
		velocity.x = speed
		move_and_slide()

func _on_timer_timeout() -> void:
	$audio_active.play()
	$rush.stop()
	rush = true
	$active.start()
	print("active")
	spawned = false

func active_over() -> void:
	$active.stop()
	print("gone")
	State.mm_active = false
	queue_free()


func player_caught(body: Node2D) -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
