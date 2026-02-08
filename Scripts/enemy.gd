class_name Enemy extends CharacterBody2D

var speed = 300.0

func _physics_process(_delta: float) -> void:
	move()

func _ready():
	pass 

func move():
	var direction = (get_node("/root/World/Gun").global_position - global_position).normalized()
	velocity = speed * direction
	move_and_slide()


func _on_hitbox_body_entered(body: Bullet) -> void:
	queue_free()
	body.queue_free()
