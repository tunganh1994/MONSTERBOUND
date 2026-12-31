shader_type spatial;
render_mode specular_disabled, ambient_light_disabled;
// Three flat colours picked by the sun. Colours are set directly, so nothing is washed out.
uniform vec4 lit : source_color = vec4(0.45, 0.85, 0.2, 1.0);
uniform vec4 mid : source_color = vec4(0.25, 0.65, 0.2, 1.0);
uniform vec4 dark : source_color = vec4(0.05, 0.35, 0.2, 1.0);
uniform float lit_edge = 0.62;
uniform float mid_edge = 0.05;
// Painted look: band edges follow large flat cells instead of a perfect circle.
uniform float facet_size = 2.2;
uniform vec3 facet_stretch = vec3(1.0);
uniform float facet_strength = 0.12;
uniform bool moss = false;
uniform vec4 moss_lit : source_color = vec4(0.55, 0.85, 0.15, 1.0);
uniform vec4 moss_mid : source_color = vec4(0.38, 0.68, 0.14, 1.0);
uniform vec4 haze : source_color = vec4(0.16, 0.5, 0.62, 1.0);
uniform float haze_start = 42.0;
uniform float haze_end = 75.0;
uniform float haze_amount = 0.5;
varying vec3 world;
varying vec3 up_normal;
varying vec3 c_lit;
varying vec3 c_mid;
varying vec3 c_dark;
varying float jitter;

vec3 hash3(vec3 p) {
	p = vec3(dot(p, vec3(127.1, 311.7, 74.7)), dot(p, vec3(269.5, 183.3, 246.1)), dot(p, vec3(113.5, 271.9, 124.6)));
	return fract(sin(p) * 43758.5453);
}

float cell(vec3 p) {
	// Eight nearest cells only; points stay near their cell centre, so no edge is missed visibly.
	vec3 i = floor(p - 0.5);
	vec3 f = p - i;
	float best = 9.0;
	float id = 0.0;
	for (int x = 0; x <= 1; x++) for (int y = 0; y <= 1; y++) for (int z = 0; z <= 1; z++) {
		vec3 g = vec3(float(x), float(y), float(z));
		vec3 h = hash3(i + g);
		vec3 d = g + 0.5 + (h - 0.5) * 0.8 - f;
		float l = dot(d, d);
		if (l < best) { best = l; id = h.x; }
	}
	return id;
}

void vertex() {
	world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	up_normal = normalize(mat3(MODEL_MATRIX) * NORMAL);
}

void fragment() {
	jitter = facet_strength > 0.0 ? (cell(world * facet_size * facet_stretch) - 0.5) * 2.0 * facet_strength : 0.0;
	float m = moss ? step(0.72, up_normal.y + jitter * 1.6) : 0.0;
	float h = smoothstep(haze_start, haze_end, -VERTEX.z) * haze_amount;
	c_lit = mix(mix(lit.rgb, moss_lit.rgb, m), haze.rgb * 1.25, h);
	c_mid = mix(mix(mid.rgb, moss_mid.rgb, m), haze.rgb, h);
	c_dark = mix(mix(dark.rgb, moss_mid.rgb * 0.6, m), haze.rgb * 0.75, h);
	ALBEDO = vec3(1.0);
}

void light() {
	float n = dot(NORMAL, LIGHT) + jitter;
	float a = smoothstep(0.35, 0.65, ATTENUATION);
	vec3 c = mix(c_dark, c_mid, smoothstep(mid_edge, mid_edge + 0.04, n) * a);
	DIFFUSE_LIGHT += mix(c, c_lit, smoothstep(lit_edge, lit_edge + 0.04, n) * a);
}
