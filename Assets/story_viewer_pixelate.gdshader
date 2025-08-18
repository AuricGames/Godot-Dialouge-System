shader_type canvas_item;
uniform float PIXEL_SIZE : hint_range(1.,64.,1.8) =1.0;
//uniform sampler2D SCREEN_TEXTURE;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec2 uv = UV;
	uv.x = FRAGCOORD.x - mod(FRAGCOORD.x,PIXEL_SIZE);
	uv.y = FRAGCOORD.y - mod(FRAGCOORD.y,PIXEL_SIZE);
	float shift = floor(PIXEL_SIZE/2.);

	uv = vec2(uv.x+shift,uv.y+shift)*(SCREEN_PIXEL_SIZE);

	COLOR = texture(TEXTURE,uv);
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
