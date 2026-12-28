shader_type sky;
uniform vec4 top : source_color; uniform vec4 mid : source_color; uniform vec4 low : source_color;
uniform vec4 cl : source_color; uniform vec4 cs : source_color;
float h(vec2 p){ return fract(sin(dot(p, vec2(127.1,311.7)))*43758.5453); }
float n(vec2 p){ vec2 i=floor(p),f=fract(p); f=f*f*(3.0-2.0*f); return mix(mix(h(i),h(i+vec2(1,0)),f.x),mix(h(i+vec2(0,1)),h(i+vec2(1,1)),f.x),f.y); }
float puff(vec2 p){ // cartoon cumulus: circles on a flat base
	float r = 0.0; vec2 c = floor(p);
	for(int i=-1;i<=1;i++) for(int k=0;k<7;k++){
		float id=c.x+float(i); float s=h(vec2(id,float(k)+3.0));
		if(h(vec2(id,99.0))<0.35) continue;
		vec2 q=vec2(id+0.5+(float(k)-3.0)*0.11, 0.06+0.22*h(vec2(id,7.0))+0.0);
		float R=(0.16-abs(float(k)-3.0)*0.028)*(0.75+0.6*s);
		vec2 d=p-q; if(d.y<-0.02) continue; r=max(r, 1.0-length(d)/R); }
	return r; }
void sky(){
	vec3 e=EYEDIR; float y=e.y;
	vec3 c=mix(low.rgb,mid.rgb,smoothstep(0.0,0.13,y)); c=mix(c,top.rgb,smoothstep(0.1,0.5,y));
	float a=atan(e.x,-e.z);
	vec2 p=vec2(a*3.4+5.2, (y-0.055)*4.2); p+= (n(p*14.0)-0.5)*0.035;
	float m=puff(p); float s=puff(p+vec2(0.035,-0.05));
	if(y>0.0 && p.y>0.0){ vec3 k=mix(cs.rgb,cl.rgb,1.0-step(0.02,s-m)*1.0); k=mix(cs.rgb,cl.rgb,smoothstep(0.24,0.27,p.y-0.0+ (n(p*6.0)-0.5)*0.12)); c=mix(c,k,smoothstep(0.0,0.03,m)); }
	COLOR=c;
}
