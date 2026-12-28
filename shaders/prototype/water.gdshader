shader_type spatial;
render_mode unshaded;
uniform vec4 a : source_color; uniform vec4 b : source_color; uniform vec4 c : source_color; uniform bool fall=false;
// Water is unshaded, so night darkens it with this colour.
uniform vec4 tint : source_color = vec4(1.0);
varying vec3 w;
float h(vec2 p){ return fract(sin(dot(p, vec2(127.1,311.7)))*43758.5453); }
float n(vec2 p){ vec2 i=floor(p),f=fract(p); f=f*f*(3.0-2.0*f); return mix(mix(h(i),h(i+vec2(1,0)),f.x),mix(h(i+vec2(0,1)),h(i+vec2(1,1)),f.x),f.y); }
void vertex(){ w=(MODEL_MATRIX*vec4(VERTEX,1.0)).xyz; }
void fragment(){
	if(fall){ float s=n(vec2(w.x*2.2,w.y*0.12+3.0)); ALBEDO=mix(b.rgb,c.rgb,step(0.45,s)); if(abs(UV.x-0.5)>0.42+0.08*n(vec2(w.y*0.4,1.0))) discard; }
	else { float s=n(vec2(w.x*0.10,w.z*0.42)); vec3 k=mix(a.rgb,b.rgb,smoothstep(0.42,0.46,s)); k=mix(k,c.rgb,step(0.84,n(vec2(w.x*0.35,w.z*1.3)))); ALBEDO=k; }
	ALBEDO*=tint.rgb;
}
