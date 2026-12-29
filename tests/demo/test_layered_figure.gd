extends GutTest
## People assembled from one layer sheet.

const FOLDER := "res://assets/placeholder/characters/"
const RIGS: Array[String] = ["vance/vance_rig.json", "aris/aris_rig.json"]


func _make(rig: String) -> LayeredFigure:
	var figure := LayeredFigure.create(FOLDER + rig, 2.7, 28.0)
	add_child_autofree(figure)
	return figure


func test_feet_stand_on_the_ground_and_the_height_is_right() -> void:
	for rig in RIGS:
		var box := _make(rig).mesh.get_aabb()
		assert_almost_eq(box.position.y, 0.0, 0.03, rig)
		assert_almost_eq(box.end.y, 2.7, 0.08, rig)


func test_the_mouth_moves_only_while_talking() -> void:
	for rig in RIGS:
		var figure := _make(rig)
		figure.talk("Xin chào, đây là một câu nói thử.")
		var mouths := {}
		for i in 30:
			figure._process(0.05)
			mouths[figure.shown("mouth")] = true
		assert_gt(mouths.size(), 1, rig)
		figure.hush()
		figure._process(0.05)
		assert_eq(figure.shown("mouth"), "mouth_smile", rig)


func test_blinks_and_opens_the_eyes_again() -> void:
	var figure := _make(RIGS[0])
	var eyes: Array[String] = []
	for i in 200:
		figure._process(0.03)
		if eyes.is_empty() or eyes[-1] != figure.shown("eyes"):
			eyes.append(figure.shown("eyes"))
	assert_has(eyes, "eyes_closed")
	assert_eq(eyes[0], "eyes_open")


func test_walking_keeps_one_foot_on_the_ground() -> void:
	var figure := _make(RIGS[1])
	figure.walking = true
	for i in 40:
		figure._process(0.03)
		assert_almost_eq(figure.mesh.get_aabb().position.y, 0.0, 0.03)


func test_a_broken_rig_is_refused() -> void:
	assert_null(LayeredFigure.create("res://content/no_such_rig.json", 2.7, 28.0))
	assert_push_error("Unusable rig file")
