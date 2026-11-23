shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	float dist = distance(UV, vec2(0.5));
	if (dist > 0.32) {
		discard;
	}
	COLOR = texture(TEXTURE, UV);
}
