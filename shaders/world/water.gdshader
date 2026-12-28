shader_type spatial;
render_mode unshaded, cull_disabled;
// Flat colour bands and short white dashes. fall = true draws the waterfall.
uniform bool fall = false;
uniform vec4 deep : source_color = vec4(0.06, 0.45, 0.83, 1.0);
uniform vec4 mid : source_color = vec4(0.09, 0.52, 0.90, 1.0);
uniform vec4 light_band : source_color = vec4(0.20, 0.68, 0.96, 1.0);
uniform vec4 foam : source_color = vec4(0.86, 0.97, 1.0, 1.0);
varying vec3 world;

float hash(vec2 p) { return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }
float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(i), hash(i + vec2(1, 0)), f.x), mix(hash(i + vec2(0, 1)), hash(i + vec2(1, 1)), f.x), f.y);
}

void vertex() { world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz; }

void fragment() {
	if (fall) {
		float s = noise(vec2(UV.x * 11.0, UV.y * 1.6 - TIME * 1.3));
		float t = noise(vec2(UV.x * 24.0 + 9.0, UV.y * 2.6 - TIME * 1.9));
		vec3 c = mix(light_band.rgb, mix(light_band.rgb, foam.rgb, 0.55), step(0.42, s));
		c = mix(c, foam.rgb, step(0.62, t * 0.55 + s * 0.45));
		c = mix(c, foam.rgb, smoothstep(0.86, 0.95, UV.y + 0.08 * noise(vec2(UV.x * 14.0, TIME * 2.0))));
		if (abs(UV.x - 0.5) > 0.46 + 0.05 * noise(vec2(UV.y * 7.0 - TIME * 1.5, 3.0))) discard;
		ALBEDO = c;
	} else {
		vec2 p = world.xz + vec2(TIME * 0.10, 0.0);
		float s = noise(vec2(p.x * 0.38, p.y * 1.9)) * 0.7 + noise(vec2(p.x * 1.1, p.y * 4.5)) * 0.3;
		vec3 c = mix(deep.rgb, mid.rgb, smoothstep(0.40, 0.48, s));
		c = mix(c, light_band.rgb, 0.75 * smoothstep(0.64, 0.68, s));
		float d = noise(vec2(p.x * 1.0 + 40.0, p.y * 4.2 + sin(TIME * 0.4) * 0.15));
		c = mix(c, foam.rgb, smoothstep(0.87, 0.89, d) * step(0.45, noise(p * 0.35 + 5.0)));
		ALBEDO = c;
	}
}
