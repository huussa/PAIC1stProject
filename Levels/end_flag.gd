extends Area2D

func _on_body_entered(_body) -> void:
	get_tree().quit()


func _on_hitbox_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
