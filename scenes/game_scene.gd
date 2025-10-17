class_name GameScene extends Node2D


var player_points := 0:
	set(value):
		player_points = value
		%ScoreLabel.text = "Score: %d" % value


func _ready():
	var used_rect: Rect2 = $TileMapLayer.get_used_rect()

	$Hat.left_bound = used_rect.position.x * 64 + 64
	$Hat.right_bound = (used_rect.position.x + used_rect.size.x) * 64 - 64


func _physics_process(_delta: float):
	for collider: Array in SuikaObject.Colliders:
		combine_suika(collider[0], collider[1])

	SuikaObject.Colliders.clear()


func _on_lost_area_body_entered(body: Node2D) -> void:
	if body is SuikaObject:
		get_tree().paused = true
		%GameOverScreen.show()


func _on_next_pull_available(suika_type: Types.Suika):
	%NextRect.texture = Globals.Sprites[suika_type]


func _on_play_again_button_pressed() -> void:
	for child in $Suikas.get_children():
		$Suikas.remove_child(child)
		child.queue_free()
	
	player_points = 0
	$AudioStreamPlayer.stop()
	$AudioStreamPlayer.play()

	%GameOverScreen.hide()
	get_tree().paused = false


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func spawn_suika(suika_type: Types.Suika, pos: Vector2) -> SuikaObject:
	var s = Globals.Prefabs[suika_type].instantiate()
	s.suika_type = suika_type
	$Suikas.add_child(s)
	s.position = pos

	return s


func combine_suika(suika_a: SuikaObject, suika_b: SuikaObject):
	player_points += 2 * suika_a.points

	$Suikas.remove_child(suika_a)
	$Suikas.remove_child(suika_b)

	var s = spawn_suika(suika_a.suika_type + 1, suika_a.position)

	var poof = Globals.PoofPrefab.instantiate()
	s.add_child(poof)

	suika_a.queue_free()
	suika_b.queue_free()






