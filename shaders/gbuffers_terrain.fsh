#version 330 compatibility

uniform sampler2D lightmap;
uniform sampler2D gtexture;

uniform float alphaTestRef = 0.1;

in vec2 lmcoord;
in vec2 texcoord;
in vec4 glcolor;

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 color;

void main() {
	color = texture(gtexture, texcoord) * glcolor;

	vec3 light = texture(lightmap, lmcoord).rgb;
	
	float block = lmcoord.x;
	float sky = lmcoord.y;

	vec3 blockLightColour = vec3(1.0, 0.85, 0.7);
	vec3 skyLightColour = vec3(0.5, 0.5, 0.5);

	light = mix(light, light * blockLightColour, block);
	light = mix(light, light * skyLightColour, sky);


	color.rgb *= light;
	if (color.a < alphaTestRef) {
		discard;
	}
}
