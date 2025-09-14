shader_type spatial;

uniform vec3 baseColor : source_color;
uniform sampler2D highlightNoise1;
uniform vec3 highlightColor1 : source_color;
uniform sampler2D highlightNoise2;
uniform vec3 highlightColor2 : source_color;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	ALBEDO = vec3(0,0,0);
	ALBEDO += mix(
		baseColor,
		mix(texture(highlightNoise1, UV).rgb*highlightColor1, texture(highlightNoise2, UV).rgb*highlightColor2, 0.5),
		0.5
	);
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
