extends Node2D


func _ready():
	var used_rect: Rect2 = $TileMapLayer.get_used_rect()
	$Hat.left_bound = used_rect.position.x * 64 + 64
	$Hat.right_bound = (used_rect.position.x + used_rect.size.x) * 64 - 64
	print(used_rect)


func _input(event: InputEvent):
	pass
	# if event is InputEventMouseButton:
	# 	if event.button_index == MOUSE_BUTTON_LEFT \
	# 			and event.is_pressed():
	# 				var s: Node2D = Suika[Types.Suika.Eye].instantiate()
	# 				add_child(s)
	# 				s.position = event.position


func _physics_process(_delta: float):
	for collider: Array in SuikaObject.Colliders:
		var suika_type: Types.Suika = collider[0].type + 1
		var pos = collider[0].position

		remove_child(collider[0])
		remove_child(collider[1])

		var s = Globals.Prefabs[suika_type].instantiate()
		s.type = suika_type
		add_child(s)
		s.position = pos

		collider[0].queue_free()
		collider[1].queue_free()

	SuikaObject.Colliders.clear()

			
