class_name Gun extends Node2D

@export var bullet_pos: Marker2D
@onready var green_health_bar = get_node("/root/World/HUD/GreenHealthBar")
@onready var white_health_bar = get_node("/root/World/HUD/WhiteHealthBar") 
var bullet_scene = preload("uid://cw7mldu58dmnu")
var health = 100
var max_health = 100
var min_health = 0

func _ready():
	health = max_health
	green_health_bar.value = health
	white_health_bar.value = 100

func _physics_process(_delta):
	look_at_mouse()
	generate_bullet()


func look_at_mouse():
	var mouse_pos = get_global_mouse_position()
	look_at(mouse_pos)

func generate_bullet():
	if Input.is_action_just_pressed("shoot"):
		var mouse_pos = get_global_mouse_position()
		var bullet = bullet_scene.instantiate()
		bullet.position = bullet_pos.global_position
		bullet.look_at(mouse_pos)
		get_parent().add_child(bullet)

func damaged(amount):
	green_health_bar.value -= amount
	health -= amount
	await get_tree().create_timer(0.5).timeout
	var tween = create_tween()
	tween.tween_property(white_health_bar, "value", green_health_bar.value, 0.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	if health <= min_health:
		queue_free()


func _on_hitbox_body_entered(body: Enemy) -> void:
	damaged(randi_range(5, 15))
	body.queue_free()
