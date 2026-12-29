class_name PrototypePlayer
extends CharacterBody3D
## Walks the placeholder hero around the test scene. Measurement code only.
## Uses the approved Aris sheet (G28): 4 idle and 6 walk frames for each of 4 directions.

const SPEED := 6.0
const IDLE_FRAMES := 4
const WALK_FRAMES := 6
const IDLE_FPS := 5.0
## The walk frames are drawn for the demo speed; 9 per second fits the scale of this valley.
const WALK_FPS := 9.0
const TOUCH_DEAD_ZONE := 0.06
const WALK_AREA := Rect2(-10.0, -2.6, 20.0, 9.6)

var _time := 0.0
var _facing := SpriteWalker.Facing.DOWN
var _walking := false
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
	var walking := not direction.is_zero_approx()
	if walking:
		_facing = SpriteWalker.pick_facing(direction, _facing)
	if walking != _walking:
		_walking = walking
		_time = 0.0
	_time += delta
	var frame := int(_time * (WALK_FPS if walking else IDLE_FPS)) % (WALK_FRAMES if walking else IDLE_FRAMES)
	_sprite.show_cell(Vector2i(frame + (IDLE_FRAMES if walking else 0), _facing))


## Walks on the spot while a measurement runs, the same way in every configuration.
func walk_on_the_spot(seconds: float) -> void:
	var frame := int(seconds * WALK_FPS) % WALK_FRAMES
	_sprite.show_cell(Vector2i(IDLE_FRAMES + frame, SpriteWalker.Facing.RIGHT))
