extends CharacterBody3D

@export var move_speed: float = 5.0
@export var jump_force: float = 4.5
@export var gravity: float = 9.8

func _physics_process(delta):
    if not is_on_floor():
        velocity.y -= gravity * delta

    var input_dir = Vector2(
        Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
        Input.get_action_strength("move_back") - Input.get_action_strength("move_forward")
    )

    input_dir = input_dir.normalized()

    var direction = Vector3(input_dir.x, 0, input_dir.y)

    velocity.x = direction.x * move_speed
    velocity.z = direction.z * move_speed

    if Input.is_action_just_pressed("jump") and is_on_floor():
        velocity.y = jump_force

    move_and_slide()
