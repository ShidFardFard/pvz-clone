shader_type spatial;
render_mode unshaded;

uniform vec4 color1 : source_color;
uniform float alpha = 1.0;

void vertex() {
	mat4 modified_model_view = VIEW_MATRIX * mat4(
		INV_VIEW_MATRIX[0],
		INV_VIEW_MATRIX[1],
		INV_VIEW_MATRIX[2],
		MODEL_MATRIX[3]
	);
	MODELVIEW_MATRIX = modified_model_view;
}

float fwrap(float x, float minimum, float maximum, float decimal_places) {
	if (minimum > maximum){
		float b4Min = minimum;
		float b4Max = maximum;
		minimum = b4Max;
		maximum = b4Min;
	}
	int intMax = int(maximum*decimal_places);
	int intMin = int(minimum*decimal_places);
	int intX = int(x*decimal_places);

	return float((intX < 0 ? intMax : intMin)+(intX % intMax-intMin))/decimal_places;
}

void fragment() {
	vec2 newUV = abs(UV-0.5)*2.0;
	vec2 noAbs = (UV-0.5)*2.0;

	float distToCenter = sqrt(newUV.x*newUV.x+newUV.y*newUV.y);

	ALBEDO = color1.rgb;
	ALPHA = clamp(1.0-distToCenter, 0.0, 1.0)*alpha;

	float angle = fwrap(atan(noAbs.y/noAbs.x)+TIME, 0.0, PI/2.0, 30.0);
	if (!(angle >= PI*0.45 || angle < PI*0.05 || angle >= PI*0.2 && angle < PI*0.3))
		ALPHA = 0.0;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
