class_name WorldView
extends Node3D
## Shows the area and turns what the player does into calls to the game session.

signal battle_started(battle: Battle)
## Id of the person close enough to talk to, or "" when nobody is.
signal neighbour_changed(npc_id: String)

const PROFESSOR := "npc.professor"
const PROFESSOR_PLACE := Vector3(1.9, 0.0, 1.5)
const TALK_DISTANCE := 2.3

var neighbour := ""

var _session: GameSession

@onready var player: Player = $Player
@onready var _camera: AreaCamera = $Camera3D


func setup(session: GameSession) -> void:
	_session = session


func _ready() -> void:
	_add_professor()
	player.walked.connect(_on_player_walked)
	place_player()


## Puts the player where the session says, for example after loading or losing.
func place_player() -> void:
	var place := _session.state.player_position
	var area := LakesidePath.WALK_AREA
	place = place.clamp(area.position, area.end)
	player.position = Vector3(place.x, 0.0, place.y)
	_camera.jump_to(place.x)
	_update_neighbour()


func _physics_process(delta: float) -> void:
	_camera.follow(player.position.x, delta)


func _add_professor() -> void:
	var professor := StaticBody3D.new()
	professor.name = "Professor"
	professor.position = PROFESSOR_PLACE
	professor.add_child(Standee.create(PROFESSOR, AreaCamera.PITCH_DEGREES))
	professor.add_child(Standee.shadow(1.5))
	var shape := CollisionShape3D.new()
	var cylinder := CylinderShape3D.new()
	cylinder.radius = 0.45
	shape.shape = cylinder
	shape.position.y = 1.0
	professor.add_child(shape)
	add_child(professor)


func _on_player_walked(distance: float) -> void:
	var place := Vector2(player.position.x, player.position.z)
	_session.state.player_position = place
	_update_neighbour()
	if LakesidePath.in_tall_grass(place):
		var battle := _session.walk_in_grass(distance, LakesidePath.ENCOUNTER_ID)
		if battle != null:
			player.release()
			battle_started.emit(battle)


func _update_neighbour() -> void:
	var near := PROFESSOR if player.position.distance_to(PROFESSOR_PLACE) < TALK_DISTANCE else ""
	if near != neighbour:
		neighbour = near
		neighbour_changed.emit(near)


## Turns Aris towards the person he talks to.
func face_neighbour() -> void:
	player.release()
	var offset := PROFESSOR_PLACE - player.position
	player.animation.face(SpriteWalker.pick_facing(Vector2(offset.x, offset.z), player.animation.facing))
