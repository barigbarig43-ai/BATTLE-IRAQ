extends SpringArm3D

@export var mouse_sensitivity: float = 0.003
@export var touch_sensitivity: float = 0.005

@export var min_pitch: float = -0.8
@export var max_pitch: float = 0.5

var is_touching := false

func _unhandled_input(event):
    if event is InputEventMouseMotion:
        rotation.y -= event.relative.x * mouse_sensitivity
        rotation.x -= event.relative.y * mouse_sensitivity

    elif event is InputEventScreenTouch:
        is_touching = event.pressed

    elif event is InputEventScreenDrag and is_touching:
        rotation.y -= event.relative.x * touch_sensitivity
        rotation.x -= event.relative.y * touch_sensitivity

    rotation.x = clamp(rotation.x, min_pitch, max_pitch)
