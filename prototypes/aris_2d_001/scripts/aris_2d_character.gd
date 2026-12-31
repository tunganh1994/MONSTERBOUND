class_name Aris2dCharacter
extends CharacterBody3D
## Moves on the XZ plane and hands the result to the animation controller.
## Touch: hold a finger, Aris walks from his place on the screen towards it.

const SPEED := 2.35
const TOUCH_DEAD_ZONE := 0.04
const SHADE_TINT := Color(0.66, 0.78, 0.86)
const SHADE_LAYER := 2

var _touch := Vector2.INF
var _shade := 0.0

@onready var animation: Aris2dAnimationController = $AnimationController
@onready var _sprite: Sprite3D = $Sprite3D


func _ready() -> void:
	motion_mode = CharacterBody3D.MOTION_MODE_FLOATING


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		_touch = event.position if event.pressed else Vector2.INF
	elif event is InputEventScreenDrag:
		_touch = event.position


func _physics_process(delta: float) -> void:
	walk(_read_direction(), delta)


## One movement step. The direction is limited to length 1, so diagonals are not faster.
func walk(direction: Vector2, delta: float) -> void:
	direction = direction.limit_length(1.0)
	velocity = Vector3(direction.x, 0.0, direction.y) * SPEED
	var before := position
	move_and_slide()
	position.y = 0.0
	animation.advance(direction, Vector2(position.x - before.x, position.z - before.z).length(), delta)
	_update_shade(delta)


func _read_direction() -> Vector2:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direction.is_zero_approx():
		direction = Vector2(
			float(Input.is_physical_key_pressed(KEY_D)) - float(Input.is_physical_key_pressed(KEY_A)),
			float(Input.is_physical_key_pressed(KEY_S)) - float(Input.is_physical_key_pressed(KEY_W))
		)
	if direction.is_zero_approx() and _touch.is_finite():
		var view := get_viewport()
		var here := view.get_camera_3d().unproject_position(global_position + Vector3.UP * 1.2)
		var offset := (_touch - here) / view.get_visible_rect().size.y
		direction = Vector2.ZERO if offset.length() < TOUCH_DEAD_ZONE else offset.normalized()
	return direction


## The sprite is unshaded to keep its colours, so tree shade is applied as a tint.
func _update_shade(delta: float) -> void:
	var sun := get_tree().get_first_node_in_group("aris_2d_sun") as Node3D
	if sun == null:
		return
	var from := global_position + Vector3.UP * 1.35
	var query := PhysicsRayQueryParameters3D.create(
		from, from + sun.global_basis.z * 30.0, SHADE_LAYER
	)
	var hit := not get_world_3d().direct_space_state.intersect_ray(query).is_empty()
	_shade = move_toward(_shade, 1.0 if hit else 0.0, delta * 6.0)
	_sprite.modulate = Color.WHITE.lerp(SHADE_TINT, _shade)
