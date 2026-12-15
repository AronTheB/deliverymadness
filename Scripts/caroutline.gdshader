shader_type canvas_item;

uniform vec4 flat_color: source_color;


void fragment() {
	COLOR = vec4(flat_color.rgb, texture(TEXTURE, UV).a * flat_color.a);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
