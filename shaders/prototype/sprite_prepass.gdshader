shader_type spatial;
// Depth Pre-Pass: smooth blending, solid pixels still write depth.
render_mode unshaded, cull_disabled, fog_disabled, depth_prepass_alpha;
#include "res://shaders/prototype/sprite_common.gdshaderinc"

void fragment() {
	vec4 color = sprite_color(UV);
	ALBEDO = color.rgb;
	ALPHA = color.a;
}
