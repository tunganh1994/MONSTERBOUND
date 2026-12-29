class_name WorldView
extends Node3D
## Shows the area and turns what the player does into calls to the game session.

signal battle_started(battle: Battle)
## Id of the person close enough to talk to, or "" when nobody is.
signal neighbour_changed(npc_id: String)

const PROFESSOR := "npc.professor"
const PROFESSOR_RIG := "res://assets/placeholder/characters/vance/vance_rig.json"
const PROFESSOR_HEIGHT := 2.7
const PROFESSOR_PLACE := Vector3(1.9, 0.0, 1.5)
const TALK_DISTANCE := 2.3
const SIDE_STEP := 1.35

var neighbour := ""

var _session: GameSession
var _professor: StandingFigure

@onready var player: Player = $Player
@onready var _camera: AreaCamera = $Camera3D
@onready var _area: LakesidePath = $Area


func setup(session: GameSession) -> void:
	_session = session


func _ready() -> void:
	_add_professor()
	player.walked.connect(_on_player_walked)
	place_player()


## Puts the player where the session says, for example after loading or losing.
func place_player() -> void:
	player.set_physics_process(true)
	var place := _session.state.player_position
	var area := LakesidePath.WALK_AREA
	place = place.clamp(area.position, area.end)
	player.position = Vector3(place.x, 0.0, place.y)
	_camera.jump_to(place.x)
	_area.grass.press(Vector2.INF)
	_touch_grass(place, 0.0)
	_update_neighbour()


func _physics_process(delta: float) -> void:
	_camera.follow(player.position.x, delta)


func _add_professor() -> void:
	var professor := StaticBody3D.new()
	professor.name = "Professor"
	professor.position = PROFESSOR_PLACE
	_professor = StandingFigure.create(PROFESSOR_RIG, PROFESSOR_HEIGHT, AreaCamera.PITCH_DEGREES)
	professor.add_child(_professor)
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
	_touch_grass(place, distance)
	if LakesidePath.in_tall_grass(place):
		var battle := _session.walk_in_grass(distance, LakesidePath.ENCOUNTER_ID)
		if battle != null:
			player.release()
			battle_started.emit(battle)


func _touch_grass(place: Vector2, distance: float) -> void:
	player.in_grass = LakesidePath.in_tall_grass(place)
	_area.grass.press(place if player.in_grass else Vector2.INF, distance)


## The moment before a battle: Aris stops and something rustles beside him.
func startle() -> void:
	player.release()
	player.set_physics_process(false)
	var place := Vector2(player.position.x, player.position.z)
	if LakesidePath.in_tall_grass(place):
		_area.grass.burst(place + Vector2(0.9, 0.1))


func _update_neighbour() -> void:
	var near := PROFESSOR if player.position.distance_to(PROFESSOR_PLACE) < TALK_DISTANCE else ""
	if near != neighbour:
		neighbour = near
		neighbour_changed.emit(near)


## Turns Aris towards the person he talks to. If he stands right in front, he first takes a
## step to the side, because he would cover the speaker.
func face_neighbour() -> void:
	player.release()
	var beside := player.position.x - PROFESSOR_PLACE.x
	if player.position.z > PROFESSOR_PLACE.z and absf(beside) < SIDE_STEP:
		var goal := PROFESSOR_PLACE.x + (SIDE_STEP if beside > 0.0 else -SIDE_STEP)
		# Made by the parent, because the world itself stands still during a dialogue.
		var step := get_parent().create_tween()
		step.tween_method(_step_to, player.position.x, goal, absf(goal - player.position.x) / Player.SPEED)
		step.tween_callback(_look_at_neighbour)
	else:
		_look_at_neighbour()


## The person moves the mouth while a line is on screen. An empty text ends the conversation.
func speak(npc_id: String, text: String) -> void:
	if npc_id != PROFESSOR:
		return
	if text == "":
		_professor.hush()
	else:
		_professor.talk(text)


func _step_to(x: float) -> void:
	var distance := x - player.position.x
	player.position.x = x
	_session.state.player_position.x = x
	player.animation.advance(Vector2(distance, 0.0), absf(distance), get_process_delta_time())


func _look_at_neighbour() -> void:
	var offset := PROFESSOR_PLACE - player.position
	player.animation.face(SpriteWalker.pick_facing(Vector2(offset.x, offset.z), player.animation.facing))
