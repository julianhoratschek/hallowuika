class_name Hat extends Node2D


signal next_pull_available(suika_type: Types.Suika)
signal spawn_requested(suika_type: Types.Suika, pos: Vector2)

const PrefabChoices = [Types.Suika.Eye, Types.Suika.Spider]

static var next_pull: Types.Suika = PrefabChoices.pick_random()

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

		spawn_requested.emit(next_pull, position)

		# var s: SuikaObject = Globals.Prefabs[next_pull].instantiate()
		#
		# s.suika_type = next_pull
		# add_sibling(s)
		# s.position = position

		next_pull = PrefabChoices.pick_random()
		next_pull_available.emit(next_pull)
