extends Node2D

var enemy_scene = preload("uid://dcuvy8wvxk8mg")
@export var enemy_spawn_timer: Timer

func _ready():
	pass
	#Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)

func _physics_process(_delta):
	pass



func _on_enemy_spawn_timer_timeout() -> void:
	var enemy = enemy_scene.instantiate()
	enemy.position = Vector2(randf_range(0, 1280), randf_range(0, 600))
	add_child(enemy)
	enemy_spawn_timer.wait_time = randf_range(0.5, 2.0)
	enemy_spawn_timer.start()
