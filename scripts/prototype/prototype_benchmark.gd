class_name PrototypeBenchmark
extends Node
## Test 1 of the M0.2 plan: warms up, records every frame on a fixed camera path,
## and appends one line per run to summary.csv. RAM, temperature and battery are
## read from outside the game; started_unix and ended_unix match them to a run.

signal run_finished(summary: Dictionary)

const PATH_SECONDS := 20.0
const PATH_WIDTH := 4.0

var warmup_seconds := 30.0
var measure_seconds := 60.0
var folder := default_folder()
var fps_cap := 0
var _running := false
var _elapsed := 0.0
var _last_ticks := 0
var _started_unix := 0.0
var _frame_ms := PackedFloat64Array()
var _gpu_ms := PackedFloat64Array()


func _ready() -> void:
	# After the rest of the scene, so a frame is recorded once it is complete.
	process_priority = 100


## A release build on Android keeps user:// private, so the files go to the
## app folder on shared storage, where adb can copy them.
static func default_folder() -> String:
	if OS.has_feature("android"):
		return OS.get_system_dir(OS.SYSTEM_DIR_DOCUMENTS, false).path_join("benchmark")
	return "user://benchmark"


func is_running() -> bool:
	return _running


## Camera side position, the same for every configuration.
func camera_x() -> float:
	return PATH_WIDTH * sin(TAU * _elapsed / PATH_SECONDS)


func elapsed() -> float:
	return _elapsed


func run(labels: Dictionary) -> Dictionary:
	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	Engine.max_fps = fps_cap
	RenderingServer.viewport_set_measure_render_time(get_viewport().get_viewport_rid(), true)
	_frame_ms.clear()
	_gpu_ms.clear()
	_elapsed = 0.0
	_started_unix = 0.0
	_last_ticks = Time.get_ticks_usec()
	_running = true
	var summary: Dictionary = await run_finished
	summary.merge(labels)
	_save(summary)
	return summary


## 1% Low is the average of the slowest 1% of frames, turned into FPS.
static func summarize(frame_ms: PackedFloat64Array) -> Dictionary:
	if frame_ms.is_empty():
		return {"frames": 0, "avg_fps": 0.0, "low_1_percent_fps": 0.0, "p95_ms": 0.0}
	var sorted := frame_ms.duplicate()
	sorted.sort()
	var total := 0.0
	for value in sorted:
		total += value
	var slow_count := maxi(1, ceili(sorted.size() * 0.01))
	var slow := 0.0
	for value in sorted.slice(-slow_count):
		slow += value
	return {
		"frames": sorted.size(),
		"avg_fps": 1000.0 * sorted.size() / total,
		"low_1_percent_fps": 1000.0 * slow_count / slow,
		"p95_ms": sorted[ceili(sorted.size() * 0.95) - 1],
	}


func _process(_delta: float) -> void:
	if not _running:
		return
	var now := Time.get_ticks_usec()
	var frame := (now - _last_ticks) / 1000.0
	_last_ticks = now
	_elapsed += frame / 1000.0
	if _elapsed < warmup_seconds:
		return
	if _started_unix == 0.0:
		_started_unix = Time.get_unix_time_from_system()
		return
	_frame_ms.append(frame)
	_gpu_ms.append(
		RenderingServer.viewport_get_measured_render_time_gpu(get_viewport().get_viewport_rid())
	)
	if _elapsed >= warmup_seconds + measure_seconds:
		_running = false
		run_finished.emit(_describe())


func _describe() -> Dictionary:
	var gpu := summarize(_gpu_ms) if _gpu_ms[-1] > 0.0 else {}
	var size := get_window().size
	var summary := {
		"started_unix": _started_unix,
		"ended_unix": Time.get_unix_time_from_system(),
		"godot": Engine.get_version_info().string,
		"renderer": RenderingServer.get_current_rendering_method(),
		"driver": RenderingServer.get_current_rendering_driver_name(),
		"device": OS.get_model_name(),
		"gpu": RenderingServer.get_video_adapter_name(),
		"resolution": "%dx%d" % [size.x, size.y],
		"refresh_hz": DisplayServer.screen_get_refresh_rate(),
		"fps_cap": fps_cap,
		"vsync": DisplayServer.window_get_vsync_mode(),
		# Empty when the device gives no GPU times.
		"gpu_avg_ms": 1000.0 / gpu["avg_fps"] if gpu else "",
		"gpu_p95_ms": gpu["p95_ms"] if gpu else "",
	}
	summary.merge(summarize(_frame_ms))
	return summary


func _save(summary: Dictionary) -> void:
	DirAccess.make_dir_recursive_absolute(folder)
	var path := folder.path_join("summary.csv")
	var is_new := not FileAccess.file_exists(path)
	var file := FileAccess.open(path, FileAccess.WRITE if is_new else FileAccess.READ_WRITE)
	if file == null:
		push_error("Cannot write %s: %s" % [path, error_string(FileAccess.get_open_error())])
		return
	file.seek_end()
	if is_new:
		file.store_csv_line(PackedStringArray(summary.keys()))
	var line := PackedStringArray()
	for value: Variant in summary.values():
		line.append(str(value))
	file.store_csv_line(line)
	file.close()

	var frames := FileAccess.open(
		folder.path_join("frames_%d.csv" % int(summary["started_unix"])), FileAccess.WRITE
	)
	frames.store_line("frame_ms,gpu_ms")
	for index in _frame_ms.size():
		frames.store_line("%.3f,%.3f" % [_frame_ms[index], _gpu_ms[index]])
