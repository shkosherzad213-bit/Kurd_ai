
extends Control

func start_game():
    get_tree().change_scene_to_file("res://main.tscn")

func quit_game():
    get_tree().quit()
