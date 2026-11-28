extends Label

@export var ammo_node: Node

func _ready():
    if ammo_node == null:
        return

    ammo_node.ammo_changed.connect(update_ammo)
    update_ammo(ammo_node.current_ammo, ammo_node.reserve_ammo)

func update_ammo(current: int, reserve: int):
    text = str(current) + " / " + str(reserve)
