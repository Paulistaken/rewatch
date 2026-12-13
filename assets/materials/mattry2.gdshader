shader_type canvas_item;

uniform float RED = 0.0;
uniform float GREEN = 0.0;
uniform float BLUE = 0.0;
uniform bool GHOST = false;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	COLOR.r += RED;
	COLOR.g += GREEN;
	COLOR.b += BLUE;
	if (GHOST) {
		COLOR.r += sin(TIME*100.0)*0.3;
		COLOR.g += cos(TIME*200.0+0.2)*0.3;
		COLOR.b += sin(TIME*125.0+37.213)*0.3;
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
