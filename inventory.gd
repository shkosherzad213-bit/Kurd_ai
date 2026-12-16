
extends Node

var keys = 0

func add_key():
    keys += 1
    print("Keys: ", keys)

func use_key():
    if keys > 0:
        keys -= 1
        return true

    return false
