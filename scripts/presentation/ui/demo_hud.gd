class_name DemoHud
extends CanvasLayer
## Goal, buttons, dialogue box and team screen shown over the world.

signal talk_requested
## True while a window is open and the world must stand still.
signal busy_changed(busy: bool)
## A new line of the conversation is on screen; an empty text ends it.
signal line_shown(npc_id: String, text: String)

const NOTICE_TIME := 3.0

var _session: GameSession
var _frame: SafeArea
var _goal: Label
var _talk: Button
var _notice: PanelContainer
var _notice_text: Label
var _dialogue: PanelContainer
var _speaker: Label
var _speaker_id := ""
var _line: Label
var _next: Button
var _team: PanelContainer
var _team_list: VBoxContainer
var _lines: PackedStringArray = []
var _bar: Control


func setup(session: GameSession) -> void:
	_session = session


func _ready() -> void:
	_frame = SafeArea.new()
	_frame.theme = UiStyle.theme()
	add_child(_frame)
	_build_bar()
	_build_notice()
	_build_dialogue()
	_build_team()


func is_busy() -> bool:
	return _dialogue.visible or _team.visible


func _unhandled_input(event: InputEvent) -> void:
	if not visible or is_busy():
		return
	if event.is_action_pressed("interact") and _talk.visible:
		get_viewport().set_input_as_handled()
		talk_requested.emit()
	elif event.is_action_pressed("open_party"):
		get_viewport().set_input_as_handled()
		_open_team()


# --- goal and buttons --------------------------------------------------------

func _build_bar() -> void:
	var column := VBoxContainer.new()
	column.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_frame.add_child(column)
	_bar = column
	var top := HBoxContainer.new()
	top.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(top)
	var panel := PanelContainer.new()
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_goal = UiStyle.label("", 20)
	_goal.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_goal.custom_minimum_size.x = 400
	panel.add_child(_goal)
	panel.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	top.add_child(panel)
	var gap := Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	gap.mouse_filter = Control.MOUSE_FILTER_IGNORE
	top.add_child(gap)
	for button: Button in [
		UiStyle.button(tr("UI_PARTY"), _open_team, 150), UiStyle.button(tr("UI_SAVE"), _save, 100),
	]:
		# Space and Enter belong to talking while the world is active.
		button.focus_mode = Control.FOCUS_NONE
		button.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
		top.add_child(button)
	var space := Control.new()
	space.size_flags_vertical = Control.SIZE_EXPAND_FILL
	space.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(space)
	_talk = UiStyle.button(tr("UI_TALK"), talk_requested.emit, 210)
	_talk.focus_mode = Control.FOCUS_NONE
	_talk.size_flags_horizontal = Control.SIZE_SHRINK_END
	_talk.add_theme_stylebox_override("normal", UiStyle.box(UiStyle.ACCENT.lightened(0.25)))
	_talk.hide()
	column.add_child(_talk)


func refresh() -> void:
	var text := ""
	for quest: QuestDefinition in _session.catalog.quests.values():
		text += "%s\n%s" % [tr(quest.name_key), tr(quest.journal[_session.state.quest(quest.id).state])]
	_goal.text = text


func show_neighbour(npc_id: String) -> void:
	_talk.visible = npc_id != ""


func _save() -> void:
	announce(tr("UI_SAVED" if _session.save() else "UI_SAVE_FAILED"))


func _build_notice() -> void:
	_notice = PanelContainer.new()
	_notice.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_notice.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	_notice.size_flags_vertical = Control.SIZE_SHRINK_END
	_notice_text = UiStyle.label("", 22)
	_notice.add_child(_notice_text)
	_notice.hide()
	_frame.add_child(_notice)


func announce(text: String) -> void:
	_notice_text.text = text
	_notice.modulate.a = 1.0
	_notice.show()
	var tween := create_tween()
	tween.tween_interval(NOTICE_TIME)
	tween.tween_property(_notice, "modulate:a", 0.0, 0.4)


# --- dialogue ----------------------------------------------------------------

func _build_dialogue() -> void:
	_dialogue = PanelContainer.new()
	_dialogue.size_flags_vertical = Control.SIZE_SHRINK_END
	_dialogue.custom_minimum_size.y = 170
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 18)
	_dialogue.add_child(row)
	var column := VBoxContainer.new()
	column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(column)
	_speaker = UiStyle.label("", 20)
	_speaker.add_theme_color_override("font_color", UiStyle.TEAL)
	column.add_child(_speaker)
	_line = UiStyle.label("", 26)
	_line.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	column.add_child(_line)
	_next = UiStyle.button(tr("UI_NEXT"), _advance, 130)
	_next.size_flags_vertical = Control.SIZE_SHRINK_END
	row.add_child(_next)
	_dialogue.hide()
	_frame.add_child(_dialogue)


func say(npc_id: String, lines: PackedStringArray) -> void:
	if lines.is_empty():
		return
	_lines = lines
	_speaker_id = npc_id
	_speaker.text = tr(npc_id.to_upper().replace(".", "_"))
	_dialogue.show()
	_bar.hide()
	_next.grab_focus()
	busy_changed.emit(true)
	_advance()


func _advance() -> void:
	if _lines.is_empty():
		_close(_dialogue)
		line_shown.emit(_speaker_id, "")
		return
	_line.text = tr(_lines[0])
	_lines = _lines.slice(1)
	line_shown.emit(_speaker_id, _line.text)


func _close(window: Control) -> void:
	window.hide()
	_bar.show()
	refresh()
	busy_changed.emit(false)


# --- team --------------------------------------------------------------------

func _build_team() -> void:
	_team = PanelContainer.new()
	_team.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	_team.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	var column := VBoxContainer.new()
	column.custom_minimum_size.x = 720
	column.add_theme_constant_override("separation", 10)
	_team.add_child(column)
	column.add_child(UiStyle.label(tr("UI_PARTY"), 30))
	_team_list = VBoxContainer.new()
	column.add_child(_team_list)
	var close := UiStyle.button(tr("UI_CLOSE"), func() -> void: _close(_team), 160)
	close.name = "Close"
	close.size_flags_horizontal = Control.SIZE_SHRINK_END
	column.add_child(close)
	_team.hide()
	_frame.add_child(_team)


func _open_team() -> void:
	_team.show()
	_bar.hide()
	_fill_team()
	busy_changed.emit(true)


func _fill_team() -> void:
	for child in _team_list.get_children():
		_team_list.remove_child(child)
		child.queue_free()
	var members := _session.state.party.members
	if members.is_empty():
		_team_list.add_child(UiStyle.label(tr("UI_EMPTY_PARTY")))
	for member in members:
		_team_list.add_child(_team_row(member, member == members[0]))
	(_team.find_child("Close", true, false) as Button).grab_focus()


func _team_row(member: CreatureInstance, leads: bool) -> HBoxContainer:
	var species := _session.catalog.creatures[member.species_id]
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 16)
	var icon := TextureRect.new()
	icon.texture = Standee.icon_of(species.id)
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	icon.custom_minimum_size = Vector2(76, 66)
	row.add_child(icon)
	var title := UiStyle.label(tr(species.name_key), 22)
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(title)
	var bar := UiStyle.hp_bar(member.hp, species.max_hp)
	bar.custom_minimum_size.x = 150
	bar.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	row.add_child(bar)
	row.add_child(UiStyle.label("%d/%d" % [member.hp, species.max_hp], 18))
	if leads:
		var first := UiStyle.label(tr("UI_FIRST"), 18)
		first.custom_minimum_size.x = 150
		row.add_child(first)
	else:
		row.add_child(UiStyle.button(tr("UI_LEAD"), _make_first.bind(member.uid), 150))
	return row


func _make_first(uid: String) -> void:
	_session.move_to_front(uid)
	_fill_team()
