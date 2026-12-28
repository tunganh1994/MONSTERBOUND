class_name Player
extends CharacterBody3D
## Walks on the ground plane with keys, or towards the place where a finger or the mouse is held.

## Emitted after every step with the distance really covered, in metres.
signal walked(distance: float)

const SPEED := 3.7
## Reaches full speed in about a tenth of a second: soft, but without a delay.
const ACCELERATION := 36.0
const GRASS_DEPTH := 0.34
const POINTER_DEAD_ZONE := 0.04
const SHADE_TINT := Color(0.66, 0.78, 0.86)
const SHADE_LAYER := 2

## Set while he stands in tall grass.
var in_grass := false

var _pointer := Vector2.INF
var _shade := 0.0

@onready var animation: SpriteWalker = $AnimationController
@onready var _sprite: Sprite3D = $Sprite3D
@onready var _shadow: Sprite3D = $Shadow


func _ready() -> void:
	motion_mode = CharacterBody3D.MOTION_MODE_FLOATING


## Fingers arrive here as mouse events, so both work the same way.
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		_pointer = event.position if event.pressed else Vector2.INF
	elif event is InputEventMouseMotion and _pointer.is_finite():
		_pointer = event.position


## Stops walking, for example when a dialogue opens or the window loses focus.
func release() -> void:
	_pointer = Vector2.INF
	velocity = Vector3.ZERO
	animation.advance(Vector2.ZERO, 0.0, 0.0)


func _physics_process(delta: float) -> void:
	walk(_read_direction(), delta)


## One movement step. The direction is limited to length 1, so diagonals are not faster.
func walk(direction: Vector2, delta: float) -> void:
	direction = direction.limit_length(1.0)
	velocity = velocity.move_toward(Vector3(direction.x, 0.0, direction.y) * SPEED, ACCELERATION * delta)
	var before := position
	move_and_slide()
	position.y = 0.0
	animation.sunk = move_toward(animation.sunk, GRASS_DEPTH if in_grass else 0.0, delta * 2.5)
	_shadow.modulate.a = 1.0 - animation.sunk / GRASS_DEPTH
	animation.advance(direction, Vector2(position.x - before.x, position.z - before.z).length(), delta)
	_update_shade(delta)
	if animation.walking:
		walked.emit(Vector2(position.x - before.x, position.z - before.z).length())


func _read_direction() -> Vector2:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if direction.is_zero_approx() and _pointer.is_finite():
		var view := get_viewport()
		var here := view.get_camera_3d().unproject_position(global_position + Vector3.UP * 1.2)
		var offset := (_pointer - here) / view.get_visible_rect().size.y
		direction = Vector2.ZERO if offset.length() < POINTER_DEAD_ZONE else offset.normalized()
	return direction


## The sprite is unshaded to keep its colours, so tree shade is applied as a tint.
func _update_shade(delta: float) -> void:
	var sun := get_tree().get_first_node_in_group("sun") as Node3D
	if sun == null:
		return
	var from := global_position + Vector3.UP * 1.35
	var query := PhysicsRayQueryParameters3D.create(
		from, from + sun.global_basis.z * 30.0, SHADE_LAYER
	)
	var hit := not get_world_3d().direct_space_state.intersect_ray(query).is_empty()
	_shade = move_toward(_shade, 1.0 if hit else 0.0, delta * 6.0)
	_sprite.modulate = Color.WHITE.lerp(SHADE_TINT, _shade)
