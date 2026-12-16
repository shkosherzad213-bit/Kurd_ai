
extends Node

func play_sound(sound: AudioStreamPlayer3D):
    if sound:
        sound.play()

func stop_sound(sound: AudioStreamPlayer3D):
    if sound:
        sound.stop()
