extends Node2D


func _ready():
	get_parent().find_child("Sprite2D").hide()


func _on_animated_sprite_2d_animation_finished() -> void:
	get_parent().find_child("Sprite2D").show()
	hide()
	queue_free()
