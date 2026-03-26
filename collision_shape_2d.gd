extends CollisionShape2D

@export var launch_force = 1200
var ball

func _on_area_2d_body_entered(body):
	if body is RigidBody2D:
		ball = body

func _input(event):
	if event.is_action_pressed("launch") and ball:
		ball.apply_impulse(Vector2(0, -launch_force))
