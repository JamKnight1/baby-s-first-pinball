extends StaticBody2D

func _on_body_entered(body):
	if body is RigidBody2D:
		body.apply_impulse((body.global_position - global_position).normalized() * 800)
