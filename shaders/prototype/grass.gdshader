shader_type spatial;
render_mode cull_disabled, specular_disabled;
// Vertex colours arrive as sRGB in Mobile but already linear in Compatibility.
varying vec3 col;
void vertex(){ col = COLOR.rgb; }
void fragment(){ NORMAL = normalize((VIEW_MATRIX * vec4(0.0,1.0,0.0,0.0)).xyz); ALBEDO = OUTPUT_IS_SRGB ? col : pow(col, vec3(2.2)); ROUGHNESS = 1.0; }
void light(){
	float n = dot(NORMAL, LIGHT);
	float b = 0.42*smoothstep(-0.05,0.02,n) + 0.38*smoothstep(0.34,0.42,n) + 0.2*smoothstep(0.72,0.8,n);
	DIFFUSE_LIGHT += b * ATTENUATION * LIGHT_COLOR / PI;
}
