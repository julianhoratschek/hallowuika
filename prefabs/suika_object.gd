class_name SuikaObject extends RigidBody2D

static var Colliders = []


var suika_type := Types.Suika.Eye:
	set(value):
		points = Globals.Points[value]
		suika_type = value

var points: int = Globals.Points[Types.Suika.Eye]

var __collided := false


func _ready():
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node):
	if body is SuikaObject and body.suika_type == suika_type \
			and not (__collided or body.__collided):
		__collided = true
		body.__collided = true
		Colliders.append([self, body])
