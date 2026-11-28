
extends CharacterBody3D

@export var move_speed: float = 5.0
@export var jump_force: float = 4.5
@export var gravity: float = 9.8

var mobile_controls: Node

func _ready():
    mobile_controls = get_node_or_null("../MobileControls")

    add_key("move_left", KEY_A)
    add_key("move_right", KEY_D)
    add_key("move_forward", KEY_W)
    add_key("move_back", KEY_S)
    add_key("jump", KEY_SPACE)

func add_key(action_name: String, key_code: Key):
    var event = InputEventKey.new()
    event.physical_keycode = key_code
    InputMap.action_add_event(action_name, event)

func _physics_process(delta):
    if not is_on_floor():
        velocity.y -= gravity * delta

    var input_dir = Input.get_vector(
        "move_left",
        "move_right",
        "move_forward",
        "move_back"
    )

    if mobile_controls != null:
        input_dir += mobile_controls.move_input

    input_dir = input_dir.limit_length(1.0)

    var direction = Vector3(input_dir.x, 0, input_dir.y)

    var camera = get_viewport().get_camera_3d()

    if camera:
        direction = camera.global_transform.basis * direction
        direction.y = 0
        direction = direction.normalized()

    velocity.x = direction.x * move_speed
    velocity.z = direction.z * move_speed

    if Input.is_action_just_pressed("jump") and is_on_floor():
        velocity.y = jump_force

    move_and_slide()
