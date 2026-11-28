extends CharacterBody3D

@export var move_speed: float = 3.0
@export var detection_range: float = 20.0
@export var attack_range: float = 2.0
@export var gravity: float = 9.8

var player: Node3D

func _ready():
    player = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
    if not is_on_floor():
        velocity.y -= gravity * delta

    if player == null:
        velocity.x = 0.0
        velocity.z = 0.0
        move_and_slide()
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
