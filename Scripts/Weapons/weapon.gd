extends Node3D

@export var damage: float = 25.0
@export var range_distance: float = 100.0

@onready var camera = get_viewport().get_camera_3d()

func shoot():
    if camera == null:
        return

    var space = get_world_3d().direct_space_state
    var origin = camera.global_position
    var end = origin + (-camera.global_transform.basis.z * range_distance)

    var query = PhysicsRayQueryParameters3D.create(origin, end)
    var result = space.intersect_ray(query)

    if result and result.collider.has_method("take_damage"):
        result.collider.take_damage(damage)
