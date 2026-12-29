shader_type spatial;
render_mode unshaded, cull_disabled, shadows_disabled, depth_prepass_alpha;
// Bends one whole drawing: COLOR says how much each vertex belongs to the head, the loose cloth
// and hair, the hanging prop and the raised hand. Lengths are pixels of the drawing, y upwards.

uniform sampler2D atlas : source_color, filter_linear_mipmap_anisotropic, repeat_disable;
uniform float metres_per_pixel;
uniform vec2 prop_pivot;
uniform float chest_height;
/** Driven by the script, so that the figure keeps moving while the world is paused. */
uniform float time;
/** 0 to 1 while talking. */
uniform float talk;
/** Number of the overlay that is visible for the eyes and the mouth, 0 for the drawing itself. */
uniform float eyes;
uniform float mouth;

void vertex() {
	vec2 p = VERTEX.xy / metres_per_pixel;
	float breath = sin(time * TAU / 3.0);
	vec2 move = vec2(0.0, 2.2 * breath * smoothstep(0.0, chest_height, p.y));
	move += COLOR.r * vec2(1.2 * sin(time * 1.3) * (1.0 - talk), 0.8 * breath + 2.0 * talk * sin(time * 5.0));
	move.x += COLOR.g * 4.0 * sin(time * 1.9 + p.y * 0.012);
	float swing = COLOR.b * radians(3.0) * sin(time * TAU / 1.6);
	vec2 arm = p - prop_pivot;
	move += vec2(arm.x * cos(swing) - arm.y * sin(swing), arm.x * sin(swing) + arm.y * cos(swing)) - arm;
	move.y += COLOR.a * talk * (3.0 + 4.0 * sin(time * 4.0));
	VERTEX.xy = (p + move) * metres_per_pixel;
	// UV2.x is the number of the overlay; hidden overlays shrink to a point.
	if (UV2.x > 0.5 && abs(UV2.x - eyes) > 0.5 && abs(UV2.x - mouth) > 0.5) {
		VERTEX = vec3(0.0);
	}
}

void fragment() {
	vec4 ink = texture(atlas, UV);
	ALBEDO = ink.rgb;
	ALPHA = ink.a;
}
