class_name DemoMain
extends Node
## Root of the demo. Switches between title, world and battle and opens the menus on top.

const WORLD := preload("res://scenes/demo/world_view.tscn")
## Pause between the rustle in the grass and the wipe.
const STARTLE_TIME := 0.3
const BATTLE := preload("res://scenes/demo/battle_view.tscn")

## Tests replace this so that they never touch a real save.
var save_path := "user://save_1.json"
var rng := RandomNumberGenerator.new()

var session: GameSession
var world: WorldView
var battle_view: BattleView

var _hud: DemoHud
var _title: TitleScreen
var _wipe := ScreenWipe.new()


func _ready() -> void:
	get_viewport().msaa_3d = Viewport.MSAA_4X
	get_tree().auto_accept_quit = false
	var loader := ContentLoader.new()
	var catalog := loader.load_all()
	for problem in loader.errors:
		push_error(problem)
	session = GameSession.new(catalog, SaveStore.new(catalog, save_path), rng)
	_title = TitleScreen.new()
	_title.setup(session, loader.errors.is_empty())
	_title.start_requested.connect(_enter_world)
	add_child(_title)
	add_child(_wipe)


func _notification(what: int) -> void:
	match what:
		NOTIFICATION_WM_CLOSE_REQUEST:
			_save_quietly()
			get_tree().quit()
		NOTIFICATION_APPLICATION_PAUSED:
			_save_quietly()
		NOTIFICATION_APPLICATION_FOCUS_OUT:
			if world != null and world.is_inside_tree():
				world.player.release()


## Not during a battle: its result is saved when it ends.
func _save_quietly() -> void:
	if session != null and world != null and battle_view == null:
		session.save()


func _enter_world(notice: String) -> void:
	_title.queue_free()
	world = WORLD.instantiate()
	world.setup(session)
	_hud = DemoHud.new()
	_hud.setup(session)
	world.neighbour_changed.connect(_hud.show_neighbour)
	world.battle_started.connect(_start_battle)
	_hud.talk_requested.connect(_talk)
	_hud.busy_changed.connect(_pause_world)
	_hud.line_shown.connect(world.speak)
	add_child(_hud)
	add_child(world)
	_hud.refresh()
	if notice != "":
		_hud.announce(tr(notice))


func _pause_world(paused: bool) -> void:
	if paused:
		world.player.release()
	world.process_mode = Node.PROCESS_MODE_DISABLED if paused else Node.PROCESS_MODE_INHERIT


func _talk() -> void:
	if world.neighbour == "":
		return
	world.face_neighbour()
	_hud.say(world.neighbour, session.talk_to(world.neighbour))


func _start_battle(battle: Battle) -> void:
	_hud.hide()
	world.startle()
	await get_tree().create_timer(STARTLE_TIME).timeout
	await _wipe.close()
	battle_view = BATTLE.instantiate()
	battle_view.setup(session, battle)
	battle_view.closed.connect(_end_battle.bind(battle))
	# The world keeps its state while it is out of the tree. Leaving waits for the physics step.
	remove_child.call_deferred(world)
	add_child.call_deferred(battle_view)
	_wipe.open.call_deferred()


func _end_battle(battle: Battle) -> void:
	session.finish_battle(battle)
	battle_view.queue_free()
	battle_view = null
	add_child(world)
	world.place_player()
	_hud.show()
	_hud.refresh()
	_wipe.open()


func _exit_tree() -> void:
	if world != null and not world.is_inside_tree():
		world.free()
