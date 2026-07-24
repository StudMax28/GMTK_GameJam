shader_type canvas_item;

uniform float progress : hint_range(0.0, 1.1, 0.05) = 0.0;
uniform float shine_thickness :hint_range(0.0, 1.0, 0.01) = 0.05;

void fragment() {
	COLOR = texture(TEXTURE, UV); // Grab the colour of the texture

	float wipe = UV.x;

	float wipe_area = step(progress, wipe + shine_thickness) - step(progress, wipe);

	COLOR = mix(
		COLOR,
		vec4(1.0, 1.0, 1.0, COLOR.a),
		wipe_area
	);
}