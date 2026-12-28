shader_type spatial;
// Far blur for the Compatibility renderer, which has no built-in depth of field.
// Drawn on a full-screen quad before other transparent objects.
render_mode unshaded, fog_disabled, shadows_disabled, depth_test_disabled, depth_draw_never, cull_disabled;
uniform sampler2D screen : hint_screen_texture, filter_linear, repeat_disable;
uniform sampler2D depth_map : hint_depth_texture, filter_nearest, repeat_disable;
uniform float far_distance = 34.0;
uniform float far_transition = 60.0;
uniform float radius_pixels = 3.2;
uniform int sample_count = 8;

void vertex() {
	POSITION = vec4(VERTEX.xy, 1.0, 1.0);
}

float blur_at(vec2 uv, mat4 inverse_projection) {
	vec3 ndc = vec3(uv, texture(depth_map, uv).r) * 2.0 - 1.0;
	vec4 view = inverse_projection * vec4(ndc, 1.0);
	return clamp((-view.z / view.w - far_distance) / far_transition, 0.0, 1.0);
}

void fragment() {
	float blur = blur_at(SCREEN_UV, INV_PROJECTION_MATRIX);
	if (blur <= 0.0) {
		discard;
	}
	vec3 total = texture(screen, SCREEN_UV).rgb;
	float weight = 1.0;
	for (int i = 0; i < sample_count; i++) {
		float angle = float(i) * 2.39996;
		float reach = sqrt((float(i) + 0.5) / float(sample_count)) * radius_pixels * blur;
		vec2 uv = SCREEN_UV + vec2(cos(angle), sin(angle)) * reach / VIEWPORT_SIZE;
		// Sharp foreground pixels must not bleed into the blurred background.
		float use = step(0.001, blur_at(uv, INV_PROJECTION_MATRIX));
		total += texture(screen, uv).rgb * use;
		weight += use;
	}
	ALBEDO = total / weight;
	ALPHA = 1.0;
}
