extends Node2D


enum Stream {
	Poof,
	Whoosh
}

const StreamFiles = {
	Stream.Poof: "res://assets/sfx/Poof.wav",
	Stream.Whoosh: "res://assets/sfx/Whoosh.wav"
}

const StreamPitches: Dictionary[Stream, Array] = {
	Stream.Poof: [0.9, 1.1],
	Stream.Whoosh: [0.7, 1.3]
}

func _ready():
	var player = $AudioStreamPlayer2D
	var rng = RandomNumberGenerator.new()

	var stream = Stream.values()[rng.rand_weighted([0.02, 0.98])]

	var p1 = StreamPitches[stream][0]
	var p2 = StreamPitches[stream][1]

	player.stream = load(StreamFiles[stream])
	player.pitch_scale = randf_range(p1, p2)
	player.play()
	get_parent().find_child("Sprite2D").hide()


func _on_animated_sprite_2d_animation_finished() -> void:
	get_parent().find_child("Sprite2D").show()
	hide()
	queue_free()
