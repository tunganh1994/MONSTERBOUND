shader_type spatial;
render_mode specular_disabled, ambient_light_disabled, cull_disabled;
// Tall grass: sways in the wind, leans away from whoever walks through and springs back.
// UV.x runs across a blade, UV.y from root to tip.
const int TRAIL = 8;
uniform vec4 tip_colour : source_color = vec4(0.61, 0.89, 0.2, 1.0);
uniform vec4 lit_colour : source_color = vec4(0.32, 0.75, 0.2, 1.0);
uniform vec4 mid_colour : source_color = vec4(0.15, 0.58, 0.22, 1.0);
uniform vec4 root_colour : source_color = vec4(0.05, 0.36, 0.2, 1.0);
// Places that press on the grass: x, z and strength. A negative strength is the spring back.
uniform vec3 trail[TRAIL];
uniform float reach = 0.85;
varying float shade;

void vertex() {
	vec2 root = MODEL_MATRIX[3].xz;
	float height = UV.y * UV.y;
	vec3 lean = vec3(0.0);
	lean.x = (sin(TIME * 1.7 + root.x * 0.7 + root.y * 0.4) + 0.4 * sin(TIME * 3.9 + root.x * 2.1)) * 0.07;
	for (int i = 0; i < TRAIL; i++) {
		vec2 away = root - trail[i].xy;
		float distance_to = length(away);
		float push = (1.0 - smoothstep(0.15, reach, distance_to)) * trail[i].z;
		// Mostly sideways: blades pushed towards the camera would cover the walker.
		lean.xz += away / max(distance_to, 0.05) * push * vec2(0.6, 0.16);
		lean.y -= abs(push) * 0.1;
	}
	vec3 place = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz + lean * height;
	VERTEX = (inverse(MODEL_MATRIX) * vec4(place, 1.0)).xyz;
	shade = fract(sin(dot(root, vec2(12.99, 78.23))) * 43758.5);
}

void fragment() {
	ALBEDO = vec3(1.0);
	NORMAL = normalize((VIEW_MATRIX * vec4(0.0, 1.0, 0.0, 0.0)).xyz);
}

void light() {
	// Flat bands like the rest of the scene; each clump moves them a little.
	float h = UV.y + (shade - 0.5) * 0.22;
	vec3 c = mix(root_colour.rgb, mid_colour.rgb, step(0.24, h));
	c = mix(c, lit_colour.rgb, step(0.5, h - (UV.x - 0.5) * 0.3));
	c = mix(c, tip_colour.rgb, step(0.8, h - (UV.x - 0.5) * 0.35));
	DIFFUSE_LIGHT += c * mix(vec3(0.5, 0.68, 0.74), vec3(1.0), smoothstep(0.35, 0.65, ATTENUATION));
}
