shader_type spatial;
// Alpha Scissor: hard cut, drawn with opaque objects.
render_mode unshaded, cull_disabled, fog_disabled;
#include "res://shaders/prototype/sprite_common.gdshaderinc"

void fragment() {
	vec4 color = sprite_color(UV);
	ALBEDO = color.rgb;
	ALPHA = color.a;
	ALPHA_SCISSOR_THRESHOLD = 0.5;
}
