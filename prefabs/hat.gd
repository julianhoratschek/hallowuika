class_name Hat extends Node2D


const PrefabChoices = [Types.Suika.Eye, Types.Suika.Spider]


var left_bound: float = 0.0
var right_bound: float = 0.0


func _process(_delta: float):
	var x := get_global_mouse_position().x

	if left_bound < x and x < right_bound:
		position.x = x


func _input(event: InputEvent):
	if (event is InputEventMouseButton
		and event.button_index == MOUSE_BUTTON_LEFT
		and event.is_pressed()):

		var suika_type: Types.Suika = PrefabChoices.pick_random()
		var s: SuikaObject = Globals.Prefabs[suika_type].instantiate()

		s.suika_type = suika_type
		add_sibling(s)
		s.position = position
