shader_type canvas_item;

void vertex() {
	VERTEX = vec2(VERTEX.x,VERTEX.y+cos(VERTEX.x * TIME / 100.0)*6.0);
}

void fragment() {
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
