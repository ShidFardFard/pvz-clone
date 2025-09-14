shader_type spatial;

uniform float checkerX = 2.0;
uniform float checkerY = 2.0;
uniform vec3 color1 : source_color;
uniform vec3 color2 : source_color;
uniform sampler2D grassDisplacementNoise;
uniform sampler2D grassAddition1Noise;
uniform vec2 grassAddition1movement = vec2(0.02, 0.01);
uniform sampler2D grassAddition2Noise;
uniform vec2 grassAddition2movement = vec2(0.01, 0.02);
uniform vec2 highlightedSquare = vec2(-1, -1);

void vertex() {
	VERTEX.y += texture(grassDisplacementNoise, UV).r;
	VERTEX.x += ((sin(TIME*2.0)*sin((UV.y+sin(UV.x*20.0))*20.0+TIME))/5.0+0.5)
				*texture(grassDisplacementNoise, UV).r;
	//VERTEX.z += (sin(TIME*2.0)*texture(grassDisplacementNoise, UV)).r;
}

void fragment() {
	int yChecker = int(int(UV.y*checkerY)%2==1);
	int xChecker = int(int(UV.x*checkerX)%2==1);
	float xor = float(xChecker^yChecker);
	
	float displacementTexMult = clamp(texture(grassDisplacementNoise, UV).r*2.0, 0.0, 1.0);
	
	if (xor == 1.0)
		ALBEDO = mix(color1*clamp(displacementTexMult+0.2, 0.0, 1.0), mix(texture(grassAddition1Noise, UV+TIME*grassAddition1movement).rgb, texture(grassAddition2Noise, UV+TIME*grassAddition2movement).rgb, 0.5), 0.3);
	else
		ALBEDO = mix(color2*clamp(displacementTexMult+0.2, 0.0, 1.0), mix(texture(grassAddition1Noise, UV+TIME*grassAddition1movement).rgb, texture(grassAddition2Noise, UV+TIME*grassAddition2movement).rgb, 0.5), 0.25);
	SPECULAR = 0.0;
	METALLIC = 0.0;
	ROUGHNESS = 1.0;
	
	if (!(highlightedSquare.x == -1.0 || highlightedSquare.y == -1.0)) {
		ALBEDO += float(int(UV.x*checkerX)==int(highlightedSquare.x)&&int(UV.y*checkerY)==int(highlightedSquare.y))*0.07;
	}
	
	//ALBEDO = vec3(((sin(TIME*2.0)*sin((UV.y+sin(UV.x*20.0))*20.0+TIME))/5.0+0.5)*texture(grassDisplacementNoise, UV).r);
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
