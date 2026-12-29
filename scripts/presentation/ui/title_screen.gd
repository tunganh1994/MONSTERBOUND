class_name TitleScreen
extends CanvasLayer
## First screen: continue, or start a new game without deleting the old save.

## Text key of something the player should know, or "".
signal start_requested(notice: String)

var _session: GameSession
var _content_ok: bool
var _column: VBoxContainer


func setup(session: GameSession, content_ok: bool) -> void:
	_session = session
	_content_ok = content_ok


func _ready() -> void:
	var back := ColorRect.new()
	back.color = UiStyle.TEAL
	back.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(back)
	var frame := SafeArea.new()
	frame.theme = UiStyle.theme()
	add_child(frame)
	var center := CenterContainer.new()
	frame.add_child(center)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 60)
	center.add_child(row)
	row.add_child(_picture())
	_column = VBoxContainer.new()
	_column.alignment = BoxContainer.ALIGNMENT_CENTER
	_column.add_theme_constant_override("separation", 16)
	row.add_child(_column)
	_show_start()


func _picture() -> TextureRect:
	var frame_of_aris := AtlasTexture.new()
	frame_of_aris.atlas = load("res://assets/characters/aris/aris_walk_sheet.png")
	frame_of_aris.region = Rect2(0, 0, 384, 689)
	var picture := TextureRect.new()
	picture.texture = frame_of_aris
	picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	picture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	picture.custom_minimum_size = Vector2(300, 540)
	return picture


func _clear() -> void:
	for child in _column.get_children():
		_column.remove_child(child)
		child.queue_free()


func _add_heading() -> void:
	var title := UiStyle.label("MONSTERBOUND", 58)
	title.add_theme_color_override("font_color", UiStyle.PAPER)
	title.add_theme_color_override("font_outline_color", UiStyle.INK)
	title.add_theme_constant_override("outline_size", 16)
	_column.add_child(title)
	_add_text("UI_SUBTITLE")


func _add_text(key: String) -> void:
	var text := UiStyle.label(tr(key), 21)
	text.add_theme_color_override("font_color", UiStyle.PAPER)
	text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	text.custom_minimum_size.x = 460
	_column.add_child(text)


func _show_start() -> void:
	_clear()
	_add_heading()
	if not _content_ok:
		_add_text("UI_CONTENT_BROKEN")
		return
	var status := _session.peek()
	var can_continue := status in [SaveStore.Status.OK, SaveStore.Status.RECOVERED]
	if status == SaveStore.Status.BROKEN:
		_add_text("UI_SAVE_BROKEN")
	elif status == SaveStore.Status.TOO_NEW:
		_add_text("UI_SAVE_TOO_NEW")
	var first: Button
	if can_continue:
		first = UiStyle.button(tr("UI_CONTINUE"), _continue, 320)
		_column.add_child(first)
	var fresh := UiStyle.button(
		tr("UI_NEW_GAME"), _start_new if status == SaveStore.Status.MISSING else _confirm_new, 320
	)
	_column.add_child(fresh)
	_add_text("UI_CONTROLS")
	(first if first != null else fresh).grab_focus()


func _confirm_new() -> void:
	_clear()
	_add_heading()
	_add_text("UI_CONFIRM_NEW")
	var back := UiStyle.button(tr("UI_NO"), _show_start, 320)
	_column.add_child(back)
	_column.add_child(UiStyle.button(tr("UI_YES"), _start_new, 320))
	back.grab_focus()


func _continue() -> void:
	var status := _session.continue_game()
	if _session.state == null:
		_show_start()
		return
	start_requested.emit("UI_SAVE_RECOVERED" if status == SaveStore.Status.RECOVERED else "")


func _start_new() -> void:
	start_requested.emit("" if _session.start_new_game() else "UI_SAVE_FAILED")
