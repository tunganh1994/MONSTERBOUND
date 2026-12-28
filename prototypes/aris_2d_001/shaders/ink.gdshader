shader_type spatial;
render_mode cull_front, unshaded, shadows_disabled;
// Contour: the mesh drawn again, pushed outwards, back faces only.
uniform float width = 1.0;
uniform vec4 ink : source_color = vec4(0.06, 0.11, 0.10, 1.0);
void vertex() {
	vec4 v = MODELVIEW_MATRIX * vec4(VERTEX, 1.0);
	v.xyz += normalize(MODELVIEW_NORMAL_MATRIX * NORMAL) * width * min(-v.z, 50.0) * 0.00095;
	POSITION = PROJECTION_MATRIX * v;
}
void fragment() { ALBEDO = ink.rgb; }
