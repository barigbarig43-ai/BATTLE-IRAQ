extends Node

@export var magazine_size: int = 30
@export var reserve_ammo: int = 120

var current_ammo: int = 0

signal ammo_changed(current, reserve)

func _ready():
    current_ammo = magazine_size
    ammo_changed.emit(current_ammo, reserve_ammo)

func shoot() -> bool:
    if current_ammo <= 0:
        return false

    current_ammo -= 1
    ammo_changed.emit(current_ammo, reserve_ammo)
    return true

func reload_weapon():
    var needed = magazine_size - current_ammo
    var available = min(needed, reserve_ammo)

    if available <= 0:
        return

    current_ammo += available
    reserve_ammo -= available
    ammo_changed.emit(current_ammo, reserve_ammo)
