// Colour-true sprite: ignores scene light and fog, takes only a time-of-day tint.
uniform sampler2D tex : source_color, filter_linear_mipmap_anisotropic, repeat_disable;
uniform vec4 tint : source_color = vec4(1.0);
// Shown part of the picture: offset in xy, size in zw.
uniform vec4 region = vec4(0.0, 0.0, 1.0, 1.0);

vec4 sprite_color(vec2 uv) {
	vec4 color = texture(tex, region.xy + uv * region.zw, -0.8);
	return vec4(color.rgb * tint.rgb, color.a);
}
