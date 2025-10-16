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
		var suika_tp: Types.Suika = collider[0].suika_type + 1
		var pos: Vector2 = collider[0].position

		player_points += 2 * collider[0].points

		remove_child(collider[0])
		remove_child(collider[1])

		var s = Globals.Prefabs[suika_tp].instantiate()
		s.suika_type = suika_tp
		add_child(s)
		s.position = pos

		collider[0].queue_free()
		collider[1].queue_free()

	SuikaObject.Colliders.clear()


func _on_lost_area_body_entered(body: Node2D) -> void:
	if body is SuikaObject:
		get_tree().quit()
