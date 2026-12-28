shader_type spatial;
render_mode specular_disabled, ambient_light_disabled;
// Calm painted lawn: broad colour patches plus short brush strokes. No textures.
uniform vec4 base : source_color = vec4(0.42, 0.76, 0.12, 1.0);
uniform vec4 bright : source_color = vec4(0.58, 0.85, 0.16, 1.0);
uniform vec4 deep : source_color = vec4(0.27, 0.65, 0.09, 1.0);
uniform vec4 shade : source_color = vec4(0.05, 0.38, 0.13, 1.0);
uniform vec4 bank : source_color = vec4(0.10, 0.45, 0.16, 1.0);
varying vec3 world;
varying vec3 c_lit;
varying float slope;

float hash(vec2 p) { return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }
float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(i), hash(i + vec2(1, 0)), f.x), mix(hash(i + vec2(0, 1)), hash(i + vec2(1, 1)), f.x), f.y);
}

void vertex() {
	world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	slope = NORMAL.y;
}

void fragment() {
	vec2 p = world.xz + vec2(37.3, 61.7);
	float ragged = noise(vec2(p.x * 9.0, p.y * 3.5)) * 0.55 + noise(p * 4.0) * 0.45;
	float broad = noise(p * 0.42 + 7.0) * 0.65 + noise(p * 1.1) * 0.35;
	vec3 c = mix(base.rgb, deep.rgb, 0.5 * smoothstep(0.52, 0.60, broad + (ragged - 0.5) * 0.30));
	float spot = noise(p * vec2(0.55, 0.9) + 31.0);
	c = mix(c, bright.rgb, 0.8 * smoothstep(0.70, 0.74, spot + (ragged - 0.5) * 0.35));
	c = mix(c, mix(c, bright.rgb, 0.35), smoothstep(0.66, 0.74, ragged));
	c_lit = mix(bank.rgb, c, smoothstep(0.75, 0.93, slope));
	ALBEDO = vec3(1.0);
}

void light() {
	DIFFUSE_LIGHT += mix(mix(shade.rgb, c_lit * 0.35, 0.35), c_lit, smoothstep(0.35, 0.65, ATTENUATION));
}
