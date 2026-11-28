extends CharacterBody3D

@export var move_speed: float = 3.0
@export var detection_range: float = 20.0
@export var attack_range: float = 2.0

var player: Node3D

func _physics_process(delta):
    if player == null:
        return

    var distance = global_position.distance_to(player.global_position)

    if distance <= detection_range and distance > attack_range:
        var direction = (player.global_position - global_position).normalized()
        velocity.x = direction.x * move_speed
        velocity.z = direction.z * move_speed
    else:
        velocity.x = 0.0
        velocity.z = 0.0

    move_and_slide()
