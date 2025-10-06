extends CharacterBody2D

@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var collision_shape_2d = $CollisionShape2D
@onready var point_light_2d: PointLight2D = $PointLight2D
@export var speed = 100


var hide = false


func _ready():
	State.add()
	print(State.room_number)


func _physics_process(delta):
	
	if Input.is_action_just_pressed("action2"):
		if point_light_2d.energy == 1:
			point_light_2d.energy = 0
		else:
			point_light_2d.energy = 1
	var direction = Input.get_axis("left", "right")
	
	velocity.x = speed * direction
	
	if Input.is_action_just_pressed("left"):
		point_light_2d.scale = Vector2(-0.346, 0.313)
		point_light_2d.position = Vector2(-96, 0)
	elif Input.is_action_just_pressed("right"):
		point_light_2d.scale = Vector2(0.346, 0.313)
		point_light_2d.position = Vector2(96, 0)
	
	move_and_slide()

func goto():
	pass
