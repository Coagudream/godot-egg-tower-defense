shader_type canvas_item;

uniform sampler2D noise1: source_color;
uniform sampler2D noise2: source_color;
uniform float weight : hint_range(0, 1) = 0.1;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec4 noise_1 = texture(noise1,UV);
	vec4 noise_2 = texture(noise2,UV);
	vec4 noise =  mix(noise_1, noise_2, weight);
	NORMAL_MAP = noise.rgb;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}



