extends Node3D

@export var damage: float = 25.0
@export var range_distance: float = 100.0

@onready var camera: Camera3D = get_viewport().get_camera_3d()
@onready var ammo = get_node_or_null("Ammo")

func shoot() -> bool:
    if camera == null:
        return false

    if ammo == null or not ammo.shoot():
        return false

    var space = get_world_3d().direct_space_state

    var origin = camera.global_position
    var end = origin + (-camera.global_transform.basis.z * range_distance)

    var query = PhysicsRayQueryParameters3D.create(origin, end)
    query.exclude = [get_parent()]

    var result = space.intersect_ray(query)

    if result:
        var target = result.collider
        var health = target.get_node_or_null("Health")

        if health == null and target.get_parent() != null:
            health = target.get_parent().get_node_or_null("Health")

        if health != null and health.has_method("take_damage"):
            health.take_damage(damage)

    return true

func reload_weapon():
    if ammo != null:
        ammo.reload_weapon()
