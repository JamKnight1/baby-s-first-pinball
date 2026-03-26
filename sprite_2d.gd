extends RigidBody2D

@export var torque_strength = 20000
var is_pressed = false

func _physics_process(delta):
	if is_pressed:
		apply_torque(torque_strength)
	else:
		apply_torque(-torque_strength * 0.5)
		
func _input(event):
	if event.is_action_pressed("flipper_left"):
		is_pressed = true
	elif event.is_action_released("flipper_left"):
		is_pressed = false
