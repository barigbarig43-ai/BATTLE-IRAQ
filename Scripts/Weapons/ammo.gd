extends Node

@export var magazine_size: int = 30
@export var reserve_ammo: int = 120

var current_ammo: int

func _ready():
    current_ammo = magazine_size

func shoot() -> bool:
    if current_ammo <= 0:
        return false

    current_ammo -= 1
    return true

func reload_weapon():
    var needed = magazine_size - current_ammo
    var available = min(needed, reserve_ammo)

    current_ammo += available
    reserve_ammo -= available
