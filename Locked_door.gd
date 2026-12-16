
extends StaticBody3D

@export var required_keys = 1
var unlocked = false

func unlock_door(inventory):
    if unlocked:
        return true

    if inventory.use_key():
        unlocked = true
        print("Door unlocked!")
        return true

    print("You need a key!")
    return false
