shader_type spatial;
render_mode cull_front, unshaded, shadows_disabled;
uniform float px = 2.4;
uniform vec4 ink : source_color = vec4(0.09,0.10,0.2,1.0);
void vertex(){
	vec4 v = MODELVIEW_MATRIX * vec4(VERTEX,1.0);
	vec3 n = normalize(MODELVIEW_NORMAL_MATRIX * NORMAL);
	v.xyz += n * px * min(-v.z, 60.0) * 0.0009;
	POSITION = PROJECTION_MATRIX * v;
}
void fragment(){ ALBEDO = ink.rgb; }
