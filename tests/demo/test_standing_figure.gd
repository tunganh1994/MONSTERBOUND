extends GutTest
## A person bent from one whole drawing.

const RIG := "res://assets/placeholder/characters/vance/vance_rig.json"


func _make() -> StandingFigure:
	var figure := StandingFigure.create(RIG, 2.7, 28.0)
	add_child_autofree(figure)
	return figure


func test_feet_stand_on_the_ground_and_the_height_is_right() -> void:
	var box := _make().mesh.get_aabb()
	assert_almost_eq(box.position.y, 0.0, 0.03)
	assert_almost_eq(box.end.y, 2.7, 0.05)


func test_the_mouth_moves_only_while_talking() -> void:
	var figure := _make()
	figure.talk("Xin chào, đây là một câu nói thử.")
	var mouths := {}
	for i in 30:
		figure._process(0.05)
		mouths[figure.shown("mouth")] = true
	assert_gt(mouths.size(), 2)
	for overlay: String in mouths:
		assert_true(overlay == "" or figure._overlays.has(overlay), overlay)
	figure.hush()
	figure._process(0.05)
	assert_eq(figure.shown("mouth"), "", "the drawing's own smile")


func test_blinks_and_opens_the_eyes_again() -> void:
	var figure := _make()
	var eyes: Array[String] = []
	for i in 200:
		figure._process(0.03)
		if eyes.is_empty() or eyes[-1] != figure.shown("eyes"):
			eyes.append(figure.shown("eyes"))
	assert_has(eyes, "eyes_closed")
	assert_eq(eyes[0], "")
	assert_gt(eyes.count(""), 1, "opens again")


func test_a_broken_rig_is_refused() -> void:
	assert_null(StandingFigure.create("res://content/no_such_rig.json", 2.7, 28.0))
	assert_push_error("Unusable rig file")
