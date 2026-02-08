class_name Bullet extends CharacterBody2D

var speed = 800.0
var mouse_pos = get_global_mouse_position()
var gun = Gun.new()

func _physics_process(_delta: float) -> void:
	velocity = Vector2(speed, 0).rotated(rotation)
	move_and_slide()
