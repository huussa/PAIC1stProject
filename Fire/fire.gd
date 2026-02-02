extends Node2D

@onready var fire = $Fire
@onready var timer = $Timer

func _ready():
	fire.visible = false
	fire.monitoring = false

func _on_pot_area_body_entered(body):
	if body.name == "Player":
		timer.start()

func _on_timer_timeout():
	fire.visible = true
	fire.monitoring = true

func _on_fire_body_entered(body):
	if body.name == "Player":
		body.die()
