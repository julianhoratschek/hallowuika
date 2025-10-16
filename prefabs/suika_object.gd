class_name SuikaObject extends RigidBody2D

static var Colliders = []

var type := Types.Suika.Eye
var __collided := false

func _ready():
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node):
	if body is SuikaObject and body.type == self.type \
			and not (__collided or body.__collided):
		__collided = true
		body.__collided = true
		Colliders.append([self, body])

