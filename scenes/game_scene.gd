extends Node2D


static var Suika = {
	Types.Suika.Eye: preload("res://prefabs/eye.tscn"),
	Types.Suika.Spider: preload("res://prefabs/spider.tscn"),
	Types.Suika.Bat: preload("res://prefabs/bat.tscn"),
	Types.Suika.Ghost: preload("res://prefabs/ghost.tscn"),
	Types.Suika.Skull: preload("res://prefabs/skull.tscn"),
	Types.Suika.Pumpkin: preload("res://prefabs/pumpkin.tscn")
}


func _ready():
	pass


func _input(event: InputEvent):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT \
				and event.is_pressed():
					var s: Node2D = Suika[Types.Suika.Eye].instantiate()
					add_child(s)
					s.position = event.position


func _physics_process(delta: float):
	for collider: Array in SuikaObject.Colliders:
		var suika_type: Types.Suika = collider[0].type + 1
		var pos = collider[0].position

		remove_child(collider[0])
		remove_child(collider[1])

		var s = Suika[suika_type].instantiate()
		s.type = suika_type
		add_child(s)
		s.position = pos

		collider[0].queue_free()
		collider[1].queue_free()

	SuikaObject.Colliders.clear()

			
