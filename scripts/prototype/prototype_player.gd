class_name PrototypePlayer
extends CharacterBody3D
## Walks the placeholder hero around the test scene. Measurement code only.
## The hero has a single drawing, so walking is shown by a small hop.

const SPEED := 6.0
const HOP_HEIGHT := 0.16
const HOPS_PER_SECOND := 3.0
const TOUCH_DEAD_ZONE := 0.06
const WALK_AREA := Rect2(-10.0, -2.6, 20.0, 9.6)

var _walk_time := 0.0
var _touch_direction := Vector2.ZERO

@onready var _sprite: PrototypeSprite = $Sprite


func _ready() -> void:
	_stay_on_ground()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		_touch_direction = _direction_from(event.position) if event.pressed else Vector2.ZERO
	elif event is InputEventScreenDrag:
		_touch_direction = _direction_from(event.position)


func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direction.is_zero_approx():
		direction = _touch_direction
	velocity = Vector3(direction.x, 0.0, direction.y) * SPEED
	move_and_slide()
	_stay_on_ground()
	_animate(direction, delta)


func _stay_on_ground() -> void:
	position.x = clampf(position.x, WALK_AREA.position.x, WALK_AREA.end.x)
	position.z = clampf(position.z, WALK_AREA.position.y, WALK_AREA.end.y)
	position.y = PrototypeValley.height(position.x, position.z)


## Touch and hold: walk from the screen centre towards the finger.
func _direction_from(screen_position: Vector2) -> Vector2:
	var view := get_viewport().get_visible_rect().size
	var offset := (screen_position - view * 0.5) / view.y
	return Vector2.ZERO if offset.length() < TOUCH_DEAD_ZONE else offset.normalized()


func _animate(direction: Vector2, delta: float) -> void:
	_walk_time = 0.0 if direction.is_zero_approx() else _walk_time + delta
	_sprite.position.y = absf(sin(_walk_time * PI * HOPS_PER_SECOND)) * HOP_HEIGHT
	if not is_zero_approx(direction.x):
		_sprite.flipped = direction.x > 0.0
