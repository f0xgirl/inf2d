extends Node2D

var entered = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("left") and State.hide == true or Input.is_action_just_pressed("right") and State.hide == true:
		State.hide = false
		z_index = 0
		print("not hidden")
	if entered == true and Input.is_action_just_pressed("action1"):
		z_index = 2
		State.hide = true
		print("hidden")
	


func _on_area_2d_body_entered(body: Node2D) -> void:
	entered = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	entered = false
