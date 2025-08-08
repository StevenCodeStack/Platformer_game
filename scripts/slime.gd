extends Node2D

const speed = 50

var direction = 1
@onready var ray_right: RayCast2D = $RayRight
@onready var ray_left: RayCast2D = $RayLeft
@onready var slime_sprite: AnimatedSprite2D = $SlimeSprite

func _process(delta: float) -> void:
	if ray_right.is_colliding():
		direction = -1;
		slime_sprite.flip_h = true
	elif ray_left.is_colliding():
		direction = 1;
		slime_sprite.flip_h = false
	position.x += direction * delta * 50
