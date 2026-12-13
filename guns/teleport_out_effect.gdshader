shader_type canvas_item;

void vertex() {
	VERTEX.x += cos(TIME*500.0*VERTEX.y)*5.0;
}

void fragment() {
	COLOR.r += sin(TIME*100.0)*0.3;
	COLOR.g += cos(TIME*200.0+0.2)*0.3;
	COLOR.b += sin(TIME*125.0+37.213)*0.3;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
