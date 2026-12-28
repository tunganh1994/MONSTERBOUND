class_name BattleView
extends Node3D
## Shows one battle: sends the player's choice to Battle and plays back the events it returns.

signal closed

const MESSAGE_TIME := 1.0
const FOV_DEGREES := 24.0

var _battle: Battle
var _session: GameSession
var _skip := false

@onready var _stage: BattleStage = $Stage
@onready var _camera: Camera3D = $Camera3D
@onready var _message: Label = %Message
@onready var _actions: GridContainer = %Actions
@onready var _cards: Dictionary[Battle.Team, PanelContainer] = {
	Battle.Team.PLAYER: %OwnCard, Battle.Team.WILD: %WildCard,
}


func setup(session: GameSession, battle: Battle) -> void:
	_session = session
	_battle = battle


func _ready() -> void:
	(%Frame as Control).theme = UiStyle.theme()
	for card: PanelContainer in _cards.values():
		card.hide()
	_fit_camera()
	get_viewport().size_changed.connect(_fit_camera)
	_play_start()


## On screens narrower than 16:9 (iPad) the width stays the same, so nobody is cut off.
func _fit_camera() -> void:
	var size := get_viewport().get_visible_rect().size
	var aspect := size.x / size.y
	_camera.fov = rad_to_deg(2.0 * atan(tan(deg_to_rad(FOV_DEGREES * 0.5)) * maxf(1.0, 16.0 / 9.0 / aspect)))


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") or (event is InputEventMouseButton and event.is_pressed()):
		_skip = true


func _play_start() -> void:
	_show_card(Battle.Team.WILD)
	_stage.show_creature(Battle.Team.WILD, _battle.wild.species_id)
	await _say(tr("BATTLE_APPEARS"))
	await _bring_in_active()
	_ask()


# --- choices -----------------------------------------------------------------

func _ask() -> void:
	if _battle.phase == Battle.Phase.REPLACE:
		_message.text = tr("BATTLE_REPLACE")
		_offer_switches(false)
		return
	_message.text = _fill("BATTLE_CHOOSE")
	_clear_actions()
	_add_action(tr("BATTLE_ATTACK"), _offer_moves)
	var capture := tr("BATTLE_CAPTURE").format({"chance": _battle.capture_chance()})
	_add_action(
		capture if _battle.can_capture() else tr("BATTLE_CAPTURE_FULL"),
		_submit.bind(BattleAction.new(BattleAction.Kind.CAPTURE)), _battle.can_capture()
	)
	_add_action(tr("BATTLE_SWITCH"), _offer_switches.bind(true), not _legal(BattleAction.Kind.SWITCH).is_empty())
	_add_action(tr("BATTLE_FLEE"), _submit.bind(BattleAction.new(BattleAction.Kind.FLEE)))


func _legal(kind: BattleAction.Kind) -> Array[BattleAction]:
	return _battle.legal_actions(Battle.Team.PLAYER).filter(
		func(action: BattleAction) -> bool: return action.kind == kind
	)


func _offer_moves() -> void:
	_clear_actions()
	for action in _legal(BattleAction.Kind.MOVE):
		var move := _session.catalog.moves[action.target]
		var button := _add_action(tr(move.name_key), _submit.bind(action))
		button.tooltip_text = tr("TYPE_" + move.type.to_upper())
		button.add_theme_stylebox_override("normal", UiStyle.box(UiStyle.TYPE_COLORS[move.type].lightened(0.35)))
	_add_action(tr("BATTLE_BACK"), _ask)


func _offer_switches(can_go_back: bool) -> void:
	_clear_actions()
	for action in _legal(BattleAction.Kind.SWITCH):
		var member := _session.state.party.find(action.target)
		var species := _session.catalog.creatures[member.species_id]
		_add_action("%s %d/%d" % [tr(species.name_key), member.hp, species.max_hp], _submit.bind(action))
	if can_go_back:
		_add_action(tr("BATTLE_BACK"), _ask)


func _clear_actions() -> void:
	for child in _actions.get_children():
		_actions.remove_child(child)
		child.queue_free()


func _add_action(text: String, action: Callable, enabled := true) -> Button:
	var button := UiStyle.button(text, action, 232.0)
	button.disabled = not enabled
	button.clip_text = true
	button.add_theme_font_size_override("font_size", 21)
	_actions.add_child(button)
	if _actions.get_child_count() == 1:
		button.grab_focus()
	return button


# --- playback ----------------------------------------------------------------

func _submit(action: BattleAction) -> void:
	_clear_actions()
	for event in _battle.submit(action):
		await _play(event)
	if _battle.phase != Battle.Phase.ENDED:
		_ask()
		return
	match _battle.outcome:
		Battle.Outcome.WON:
			await _say(tr("BATTLE_WON"))
		Battle.Outcome.LOST:
			await _say(tr("BATTLE_LOST"), 2.0)
	closed.emit()


func _play(event: Dictionary) -> void:
	match event["kind"]:
		"hit", "missed":
			await _play_move(event)
		"fainted":
			await _stage.play_faint(event["team"])
			await _say(tr("BATTLE_FAINTED").format({"name": _name_of(event["team"])}))
		"switched":
			await _bring_in_active()
		"capture":
			_message.text = tr("BATTLE_CRYSTAL")
			await _stage.play_capture(event["caught"])
			await _say(_fill("BATTLE_CAUGHT" if event["caught"] else "BATTLE_BROKE_FREE"), 1.6)
		"fled":
			await _say(tr("BATTLE_FLED"))


func _play_move(event: Dictionary) -> void:
	var team: Battle.Team = event["team"]
	var other := Battle.Team.WILD if team == Battle.Team.PLAYER else Battle.Team.PLAYER
	var move := _session.catalog.moves[event["move"]]
	var words := {"name": _name_of(team), "move": tr(move.name_key)}
	var missed: bool = event["kind"] == "missed"
	_message.text = tr("BATTLE_MISSED" if missed else "BATTLE_USES").format(words)
	await _stage.play_attack(team)
	if missed:
		await _wait(MESSAGE_TIME)
		return
	var factor: float = event["effectiveness"]
	_move_bar(other, event["hp"])
	await _stage.play_hit(other, move.type, factor > 1.0 or event["critical"])
	await _wait(0.5)
	if event["critical"]:
		await _say(tr("BATTLE_CRITICAL"), 0.8)
	if factor > 1.0:
		await _say(tr("BATTLE_STRONG"), 0.8)
	elif factor < 1.0:
		await _say(tr("BATTLE_WEAK"), 0.8)


func _bring_in_active() -> void:
	_show_card(Battle.Team.PLAYER)
	_message.text = _fill("BATTLE_SWITCHED")
	await _stage.show_creature(Battle.Team.PLAYER, _battle.active.species_id)
	await _wait(0.6)


func _say(text: String, time := MESSAGE_TIME) -> void:
	_message.text = text.format({"wild": _name_of(Battle.Team.WILD, false)})
	await _wait(time)


## Waits, but a press of the talk key or a tap moves on at once.
func _wait(time: float) -> void:
	_skip = false
	while time > 0.0 and not _skip:
		await get_tree().process_frame
		time -= get_process_delta_time()


func _name_of(team: Battle.Team, with_wild := true) -> String:
	var plain := tr(_battle.species(team).name_key)
	return tr("BATTLE_WILD_NAME").format({"name": plain}) if team == Battle.Team.WILD and with_wild else plain


func _fill(key: String) -> String:
	return tr(key).format({"own": _name_of(Battle.Team.PLAYER), "wild": _name_of(Battle.Team.WILD, false)})


# --- cards -------------------------------------------------------------------

func _show_card(team: Battle.Team) -> void:
	var card := _cards[team]
	for child in card.get_children():
		card.remove_child(child)
		child.queue_free()
	var species := _battle.species(team)
	var hp := _battle.creature(team).hp
	var column := VBoxContainer.new()
	column.add_child(UiStyle.label(tr(species.name_key), 24))
	var types := species.types.map(func(type: String) -> String: return tr("TYPE_" + type.to_upper()))
	column.add_child(UiStyle.label(" · ".join(types), 17))
	var bar := UiStyle.hp_bar(hp, species.max_hp)
	bar.name = "Bar"
	column.add_child(bar)
	var number := UiStyle.label("", 18)
	number.name = "Number"
	column.add_child(number)
	column.name = "Column"
	card.add_child(column)
	card.show()
	_write_number(team, hp)


func _move_bar(team: Battle.Team, hp: int) -> void:
	create_tween().tween_property(_cards[team].get_node("Column/Bar"), "value", hp, 0.4)
	_write_number(team, hp)


func _write_number(team: Battle.Team, hp: int) -> void:
	(_cards[team].get_node("Column/Number") as Label).text = tr("BATTLE_HP").format(
		{"hp": hp, "max": _battle.species(team).max_hp}
	)
